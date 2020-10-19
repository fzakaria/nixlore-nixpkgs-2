From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Remove trailing whitespace
Date: Mon, 19 Oct 2020 03:27:31 +0000
Message-ID: <101048.patch.04bac4958cd5@nixpkgs.nixlore.dev>
In-Reply-To: <101048@nixpkgs.nixlore.dev>
References: <101048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101048/commits/04bac4958cd5034df19709e4bdd1954326b1f583
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/imgbrd-grabber/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/imgbrd-grabber/default.nix b/pkgs/applications/graphics/imgbrd-grabber/default.nix
index 883279511162..f07db4c5c4a6 100644
--- a/pkgs/applications/graphics/imgbrd-grabber/default.nix
+++ b/pkgs/applications/graphics/imgbrd-grabber/default.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
     mv $out/bin/* $out/share/Grabber/
 
     cd ../..
-    # run the package.sh with $out/share/Grabber as the $APP_DIR 
+    # run the package.sh with $out/share/Grabber as the $APP_DIR
     sh ./scripts/package.sh $out/share/Grabber
 
     # add symlinks for the binaries to $out/bin
