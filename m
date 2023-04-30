From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefetch-npm-deps: fix reproducibility
Date: Sun, 30 Apr 2023 14:34:44 +0000
Message-ID: <214454.c1529039400@nixpkgs.nixlore.dev>
In-Reply-To: <214454@nixpkgs.nixlore.dev>
References: <214454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214454#issuecomment-1529039400
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, I've now confirmed all 46 npm FODs in nixpkgs still reproduce to the same hash after this change (and now some like `open-stage-control.npmDeps` won't randomly get a different hash sometimes)

FODs checked, by attr (required some local changes not in nixpkgs to get all of them exposed via attrs):
```
ansible-language-server.npmDeps
audiobookshelf.npmDeps
authelia.web.npmDeps
bitwarden.npmDeps
cdxgen.npmDeps
deltachat-desktop.npmDeps
docker-compose-language-service.npmDeps
dot-language-server.npmDeps
element-desktop.keytar.npmDeps
emscripten.nodeModules.npmDeps
evcc.npmDeps
forgejo.frontend.npmDeps
geph.gui.gephgui.npmDeps
hred.npmDeps
iosevka-comfy.comfy-duo.npmDeps
iosevka-comfy.comfy-fixed.npmDeps
iosevka-comfy.comfy-motion-duo.npmDeps
iosevka-comfy.comfy-motion-fixed.npmDeps
iosevka-comfy.comfy-motion.npmDeps
iosevka-comfy.comfy-wide-duo.npmDeps
iosevka-comfy.comfy-wide-fixed.npmDeps
iosevka-comfy.comfy-wide.npmDeps
iosevka-comfy.comfy.npmDeps
iosevka.npmDeps
kaufkauflist.npmDeps
lv_img_conv.npmDeps
matrix-appservice-irc.npmDeps
mongosh.npmDeps
mpvScripts.webtorrent-mpv-hook.npmDeps
open-stage-control.npmDeps
paperless-ngx.frontend.npmDeps
photoprism.frontend.npmDeps
pnpm-lock-export.npmDeps
sharing.npmDeps
sunshine.ui.npmDeps
terminal-stocks.npmDeps
torq.web.npmDeps
twspace-crawler.npmDeps
uptime-kuma.npmDeps
vaultwarden.webvault.npmDeps
vieb.npmDeps
vsce.npmDeps
webcord-vencord.vencord.npmDeps
webcord.npmDeps
zigbee2mqtt.npmDeps
zinc.webui.npmDeps
```
