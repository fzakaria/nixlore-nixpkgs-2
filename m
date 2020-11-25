From: "Thibaut Marty" <github@thibautmarty.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] herbstluftwm: add maintainership
Date: Wed, 25 Nov 2020 17:57:57 +0000
Message-ID: <104920.patch.5ce3719c437b@nixpkgs.nixlore.dev>
In-Reply-To: <104920@nixpkgs.nixlore.dev>
References: <104920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104920/commits/5ce3719c437bbbe389debf9aec6f10938b8a9cad
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/herbstluftwm/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
index c4bdcb4ca753..2c8d56c77124 100644
--- a/pkgs/applications/window-managers/herbstluftwm/default.nix
+++ b/pkgs/applications/window-managers/herbstluftwm/default.nix
@@ -38,10 +38,11 @@ stdenv.mkDerivation rec {
     libXrandr
   ];
 
-  meta = {
+  meta = with lib; {
     description = "A manual tiling window manager for X";
     homepage = "https://herbstluftwm.org/";
-    license = lib.licenses.bsd2;
-    platforms = lib.platforms.linux;
+    license = licenses.bsd2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ thibautmarty ];
   };
 }
