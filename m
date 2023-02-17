From: =?utf-8?q?Joshua_Niemel=C3=A4?= <josh@jniemela.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] julia_19: 1.9.0-beta2 -> 1.9.0-beta4
Date: Fri, 17 Feb 2023 13:44:49 +0000
Message-ID: <216803.patch.e37ca9c317ba@nixpkgs.nixlore.dev>
In-Reply-To: <216803@nixpkgs.nixlore.dev>
References: <216803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216803/commits/e37ca9c317ba0eaba8573ccf1427573c8a35b2aa
X-GitHub-Login: joshniemela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/1.9.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/julia/1.9.nix b/pkgs/development/compilers/julia/1.9.nix
index 71bf442c82cd..75c7e5f40406 100644
--- a/pkgs/development/compilers/julia/1.9.nix
+++ b/pkgs/development/compilers/julia/1.9.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "julia";
-  version = "1.9.0-beta2";
+  version = "1.9.0-beta4";
 
   src = fetchurl {
     url = "https://github.com/JuliaLang/julia/releases/download/v${version}/julia-${version}-full.tar.gz";
-    hash = "sha256-LTQp5vBMOSlwThYpSIv/UNJ9eIU+WId/XWGFxsrQEzs=";
+    hash = "sha256-Ipfps2wxPV30nbOxDZ0K39jFB1lNz16aXgFhIKBOquM=";
   };
 
   patches = [
