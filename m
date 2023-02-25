From: "Hideaki Kawai" <kayhide@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Fix format
Date: Sat, 25 Feb 2023 12:36:54 +0000
Message-ID: <218239.patch.4cc722ec6e74@nixpkgs.nixlore.dev>
In-Reply-To: <218239@nixpkgs.nixlore.dev>
References: <218239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218239/commits/4cc722ec6e74263884e96fa1af8e22bffc962f2c
X-GitHub-Login: kayhide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/chemistry/xcrysden/default.nix | 6 ++----
 pkgs/development/libraries/togl/default.nix              | 2 +-
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/chemistry/xcrysden/default.nix b/pkgs/applications/science/chemistry/xcrysden/default.nix
index 39c17a89c73c..fec9720b425d 100644
--- a/pkgs/applications/science/chemistry/xcrysden/default.nix
+++ b/pkgs/applications/science/chemistry/xcrysden/default.nix
@@ -18,20 +18,18 @@ let
     tgz = "bwidget-${ver}.tar.gz";
     src = fetchurl {
       url = "mirror://sourceforge.net/projects/tcllib/files/BWidget/${ver}/${tgz}";
-      sha256 = "sha256-dtj0IoDnFgJCGG0SQ3lJgw6r1QCabBT059ug9mFAOoE=";
+      hash = "sha256-dtj0IoDnFgJCGG0SQ3lJgw6r1QCabBT059ug9mFAOoE=";
     };
   };
-
 in
 
-
 gcc8Stdenv.mkDerivation rec {
   pname = "xcrysden";
   version = "1.6.2";
 
   src = fetchurl {
     url = "http://www.xcrysden.org/download/xcrysden-${version}.tar.gz";
-    sha256 = "sha256-gRc27lmL7BpbQn/RDk4GOjDdfK2ulqQ6ULNs6QpPUD8=";
+    hash = "sha256-gRc27lmL7BpbQn/RDk4GOjDdfK2ulqQ6ULNs6QpPUD8=";
   };
 
   buildInputs = [
diff --git a/pkgs/development/libraries/togl/default.nix b/pkgs/development/libraries/togl/default.nix
index 595d7e041933..7442d5cc54ff 100644
--- a/pkgs/development/libraries/togl/default.nix
+++ b/pkgs/development/libraries/togl/default.nix
@@ -13,7 +13,7 @@ tcl.mkTclDerivation rec {
 
   src = fetchurl {
     url = "mirror://sourceforge.net/projects/togl/files/Togl/${version}/Togl${version}-src.tar.gz";
-    sha256 = "sha256-t9SpC7rTrKYY1QXumef9j7BMgp9jIx3aI2D1V7o/dhA=";
+    hash = "sha256-t9SpC7rTrKYY1QXumef9j7BMgp9jIx3aI2D1V7o/dhA=";
   };
 
   postPatch = ''
