From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everspace: don't use pango alias
Date: Sat, 27 Aug 2022 13:01:29 +0000
Message-ID: <188500.patch.362cdab1e0e3@nixpkgs.nixlore.dev>
In-Reply-To: <188500@nixpkgs.nixlore.dev>
References: <188500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188500/commits/362cdab1e0e34c23d5a4d618662c8ec92341b612
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/everspace/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/everspace/default.nix b/pkgs/games/everspace/default.nix
index dce777a68cb1..157a3bf45e93 100644
--- a/pkgs/games/everspace/default.nix
+++ b/pkgs/games/everspace/default.nix
@@ -3,7 +3,7 @@
   lib, stdenv, requireFile, autoPatchelfHook, unzip,
 
   # Everspace Dependencies
-  cairo, gdk-pixbuf, gnome2, gtk2-x11, libGL, openal,
+  cairo, gdk-pixbuf, pango, gtk2-x11, libGL, openal,
 
   # Unreal Engine 4 Dependencies
   xorg
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
   buildInputs = [
     cairo
     gdk-pixbuf
-    gnome2.pango
+    pango
     gtk2-x11
     openal
     stdenv.cc.cc.lib
