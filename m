From: "Niko Strijbol" <strijbol.niko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] jetbrains-jcef: use pname instead of name
Date: Fri, 05 May 2023 20:37:52 +0000
Message-ID: <230187.patch.220c4bc0d41f@nixpkgs.nixlore.dev>
In-Reply-To: <230187@nixpkgs.nixlore.dev>
References: <230187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230187/commits/220c4bc0d41fb49f159f317ddd0f0f6cb73e4dc0
X-GitHub-Login: selmison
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
