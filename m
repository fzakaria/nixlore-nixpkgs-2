From: "Yurii Rashkovskii" <yrashk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] why3: 1.3.1 -> 1.3.2
Date: Sat, 05 Sep 2020 16:09:18 +0000
Message-ID: <97241.patch.0f2071a063ae@nixpkgs.nixlore.dev>
In-Reply-To: <97241@nixpkgs.nixlore.dev>
References: <97241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97241/commits/0f2071a063aef8f4ced37e31ff0e49ac162ebf50
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/logic/why3/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/science/logic/why3/default.nix b/pkgs/applications/science/logic/why3/default.nix
index b9bd2172bb1c..653cc32c9ee1 100644
--- a/pkgs/applications/science/logic/why3/default.nix
+++ b/pkgs/applications/science/logic/why3/default.nix
@@ -3,11 +3,11 @@
 
 stdenv.mkDerivation {
   pname = "why3";
-  version = "1.3.1";
+  version = "1.3.2";
 
   src = fetchurl {
-    url = "https://gforge.inria.fr/frs/download.php/file/38291/why3-1.3.1.tar.gz";
-    sha256 = "16zcrc60zz2j3gd3ww93z2z9x2jkxb3kr57y8i5rcgmacy7mw3bv";
+    url = "https://gforge.inria.fr/frs/download.php/file/38366/why3-1.3.2.tar.gz";
+    sha256 = "09d52ixpgbz7bdz7m778w7z1b1s5zfclxjxfrndfz7f6fndywlw7";
   };
 
   buildInputs = with ocamlPackages; [
