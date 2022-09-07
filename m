From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] prusa-slicer: 2.4.2 -> 2.5.0
Date: Wed, 07 Sep 2022 14:23:15 +0000
Message-ID: <190138.patch.02fdc5b9419a@nixpkgs.nixlore.dev>
In-Reply-To: <190138@nixpkgs.nixlore.dev>
References: <190138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190138/commits/02fdc5b9419a98712b7570df155b0eb960552e22
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 936efd60e95b..286abfb3fdb1 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -22,6 +22,7 @@
 , libpng
 , mpfr
 , nlopt
+, opencascade-occt
 , openvdb
 , pcre
 , qhull
@@ -48,7 +49,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "prusa-slicer";
-  version = "2.4.2";
+  version = "2.5.0";
 
   nativeBuildInputs = [
     cmake
@@ -74,6 +75,7 @@ stdenv.mkDerivation rec {
     libpng
     mpfr
     nlopt
+    opencascade-occt
     openvdb
     pcre
     systemd
@@ -133,7 +135,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "prusa3d";
     repo = "PrusaSlicer";
-    sha256 = "17p56f0zmiryy8k4da02in1l6yxniz286gf9yz8s1gaz5ksqj4af";
+    sha256 = "sha256-wLe+5TFdkgQ1mlGYgp8HBzugeONSne17dsBbwblILJ4=";
     rev = "version_${version}";
   };
 
