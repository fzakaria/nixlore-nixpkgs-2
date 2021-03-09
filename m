From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/audio/renoise/default.nix
Date: Tue, 09 Mar 2021 19:45:09 +0000
Message-ID: <115606.patch.d4b36e702626@nixpkgs.nixlore.dev>
In-Reply-To: <115606@nixpkgs.nixlore.dev>
References: <115606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115606/commits/d4b36e702626710699b4235d47daf0c949fc79fc
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/renoise/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/renoise/default.nix b/pkgs/applications/audio/renoise/default.nix
index fd9a9f00502d..03cec44c272f 100644
--- a/pkgs/applications/audio/renoise/default.nix
+++ b/pkgs/applications/audio/renoise/default.nix
@@ -54,9 +54,7 @@ stdenv.mkDerivation rec {
 
     # Desktop item icons
     mkdir -p $out/share/icons/hicolor/{48x48,64x64,128x128}/apps
-    cp Installer/renoise-48.png $out/share/icons/hicolor/48x48/apps/renoise.png
-    cp Installer/renoise-64.png $out/share/icons/hicolor/64x64/apps/renoise.png
-    cp Installer/renoise-128.png $out/share/icons/hicolor/128x128/apps/renoise.png
+    cp Installer/renoise-{48,64,128}.png $out/share/icons/hicolor/{48x48,64x64,128x128}/apps/renoise.png
   '';
 
   postFixup = ''
