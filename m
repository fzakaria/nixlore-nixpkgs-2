From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] baresip: add missing default modules to installCheckPhase checks
Date: Sun, 13 Dec 2026 12:56:54 +0000
Message-ID: <601841.patch.904ff66b91d7@nixpkgs.nixlore.dev>
In-Reply-To: <601841@nixpkgs.nixlore.dev>
References: <601841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601841/commits/904ff66b91d77da0eecc2c571577a1326c153f82
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I62a60247d042055429cc4c94da7881686a6a6964
---
 pkgs/by-name/ba/baresip/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ba/baresip/package.nix b/pkgs/by-name/ba/baresip/package.nix
index ddb206cbde3a..4ecc82217d9f 100644
--- a/pkgs/by-name/ba/baresip/package.nix
+++ b/pkgs/by-name/ba/baresip/package.nix
@@ -125,6 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
         "account"
         "alsa"
         "aubridge"
+        "augain"
         "auconv"
         "aufile"
         "auresamp"
@@ -148,6 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
         "httpd"
         "httpreq"
         "ice"
+        "in_band_dtmf"
         "l16"
         "menu"
         "mixausrc"
