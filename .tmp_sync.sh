#!/bin/zsh
SRC=/Users/tobycroft/Documents/GitHub/vue_aoss_admin/dist
DST=/Users/tobycroft/Documents/GitHub/fe_aoss_admin
REPO=/Users/tobycroft/Documents/GitHub/fe_aoss_admin

cp -R "$SRC/assets" "$DST/"
cp "$SRC/index.html" "$DST/"
cp "$SRC/favicon.svg" "$DST/"

git -C "$REPO" add -A
git -C "$REPO" commit -m "deploy: sync local build for column order" || true
git -C "$REPO" push || echo "FE push failed"

rm -f "$0"
echo "fe sync done"