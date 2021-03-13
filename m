From: "omg" <omgbebebe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photoflare: fix warnings
Date: Sat, 13 Mar 2021 08:44:01 +0000
Message-ID: <116154.patch.b31f3593ed2b@nixpkgs.nixlore.dev>
In-Reply-To: <116154@nixpkgs.nixlore.dev>
References: <116154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116154/commits/b31f3593ed2bff6d4695f92417debdff603897b1
X-GitHub-Login: omgbebebe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- set license to gpl3Plus
- remove unnecessary `enableParallelBuilding` parameter
---
 pkgs/applications/graphics/photoflare/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/photoflare/default.nix b/pkgs/applications/graphics/photoflare/default.nix
index 0c25364b76aa..303f5170d8e6 100644
--- a/pkgs/applications/graphics/photoflare/default.nix
+++ b/pkgs/applications/graphics/photoflare/default.nix
@@ -19,13 +19,11 @@ mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = "-I${graphicsmagick}/include/GraphicsMagick";
 
-  enableParallelBuilding = true;
-
   meta = with lib; {
     description = "A cross-platform image editor with a powerful features and a very friendly graphical user interface";
     homepage = "https://photoflare.io";
     maintainers = [ maintainers.omgbebebe ];
-    license = licenses.gpl3;
+    license = licenses.gpl3Plus;
     platforms = platforms.linux;
   };
 }
