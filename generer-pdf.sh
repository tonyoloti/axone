#!/bin/sh
# Regénère toutes les fiches PDF à partir des pages de tutoriels.
#   tutoriels/*.html  ->  fiches/*.pdf     (publics, en ligne)
#   adherents/*.html  ->  adherents/*.pdf  (réservés, envoyés par email, jamais mis en ligne)
# Usage (Git Bash) : sh generer-pdf.sh
cd "$(dirname "$0")" || exit 1
CHROME="/c/Program Files/Google/Chrome/Application/chrome.exe"
ROOT="$(pwd -W 2>/dev/null || pwd)"
mkdir -p fiches
pdf() { # $1 dossier source, $2 dossier de sortie
  for f in "$1"/*.html; do
    [ -e "$f" ] || continue
    n=$(basename "$f" .html)
    "$CHROME" --headless=new --disable-gpu --no-pdf-header-footer --virtual-time-budget=8000 \
      --print-to-pdf="$ROOT/$2/$n.pdf" "file:///$ROOT/$1/$n.html" 2>/dev/null
    [ -s "$2/$n.pdf" ] && echo "ok  $2/$n.pdf" || echo "ECHEC $n"
  done
}
pdf tutoriels fiches
pdf adherents adherents
