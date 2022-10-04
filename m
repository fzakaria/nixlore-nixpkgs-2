From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tcllib: 1.20 -> 1.21
Date: Tue, 04 Oct 2022 08:57:31 +0000
Message-ID: <194374.patch.6f8574855488@nixpkgs.nixlore.dev>
In-Reply-To: <194374@nixpkgs.nixlore.dev>
References: <194374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194374/commits/6f8574855488fdf3e0e0ae44a427f8815edefdcd
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tcllib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/tcllib/default.nix b/pkgs/development/libraries/tcllib/default.nix
index 90c4528a6454..513437f88896 100644
--- a/pkgs/development/libraries/tcllib/default.nix
+++ b/pkgs/development/libraries/tcllib/default.nix
@@ -2,15 +2,15 @@
 
 tcl.mkTclDerivation rec {
   pname = "tcllib";
-  version = "1.20";
+  version = "1.21";
 
   src = fetchurl {
     url = "mirror://sourceforge/tcllib/tcllib-${version}.tar.gz";
-    sha256 = "0wax281h6ksz974a5qpfgf9y34lmlpd8i87lkm1w94ybbd3rgc73";
+    sha256 = "sha256-RrK7XsgEk2OuAWRa8RvaO9tdsQYp6AfYHRrUbNG+rVA=";
   };
 
   meta = {
-    homepage = "https://sourceforge.net/projects/tcllib/";
+    homepage = "https://core.tcl-lang.org/tcllib/";
     description = "Tcl-only library of standard routines for Tcl";
     license = lib.licenses.tcltk;
     platforms = lib.platforms.unix;
