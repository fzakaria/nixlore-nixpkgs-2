From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evolution: 3.36.4 -> 3.36.5
Date: Sun, 09 Aug 2020 12:53:05 +0000
Message-ID: <95004.patch.05f16c5597a1@nixpkgs.nixlore.dev>
In-Reply-To: <95004@nixpkgs.nixlore.dev>
References: <95004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95004/commits/05f16c5597a10bdcc38cd3dcd7762ea5138160e7
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/apps/evolution/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-3/apps/evolution/default.nix b/pkgs/desktops/gnome-3/apps/evolution/default.nix
index e6b2db3330eb..f27050cd68f7 100644
--- a/pkgs/desktops/gnome-3/apps/evolution/default.nix
+++ b/pkgs/desktops/gnome-3/apps/evolution/default.nix
@@ -43,11 +43,11 @@
 
 stdenv.mkDerivation rec {
   pname = "evolution";
-  version = "3.36.4";
+  version = "3.36.5";
 
   src = fetchurl {
     url = "mirror://gnome/sources/evolution/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "0vgd3i5zrs4r0i0700hhl89c66j41bgdzg9j8wdf0w8irlqj5xv2";
+    sha256 = "1hpjd5d3z52xcjcc1hg5z8ypnx2y6ml9snyrlpflg9bx16yhxm1x";
   };
 
   nativeBuildInputs = [
