From: "Niko Strijbol" <strijbol.niko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetbrains-jcef: use pname instead of name
Date: Mon, 03 Apr 2023 09:40:13 +0000
Message-ID: <224453.patch.e2a11e4e29f5@nixpkgs.nixlore.dev>
In-Reply-To: <224453@nixpkgs.nixlore.dev>
References: <224453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224453/commits/e2a11e4e29f51408da551e2a196728dae8566598
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jetbrains-jdk/jcef.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
index 5ce9a414ba8e..d3785703da33 100644
--- a/pkgs/development/compilers/jetbrains-jdk/jcef.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
@@ -75,7 +75,7 @@ let rpath = lib.makeLibraryPath [
 buildType = if debugBuild then "Debug" else "Release";
 
 in stdenv.mkDerivation rec {
-  name = "jcef-jetbrains";
+  pname = "jcef-jetbrains";
   rev = "3dfde2a70f1f914c6a84ba967123a0e38f51053f";
   # This is the commit number
   # Currently from the 231 branch: https://github.com/JetBrains/jcef/tree/231
