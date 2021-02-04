From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin: 1.4.21 -> 1.4.30
Date: Thu, 04 Feb 2021 21:25:47 +0000
Message-ID: <111960.patch.40f661a4f26e@nixpkgs.nixlore.dev>
In-Reply-To: <111960@nixpkgs.nixlore.dev>
References: <111960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111960/commits/40f661a4f26e87251696e3887aa7977d0eb61aab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/kotlin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/kotlin/default.nix b/pkgs/development/compilers/kotlin/default.nix
index cd613c1b33be..6689011cf8f2 100644
--- a/pkgs/development/compilers/kotlin/default.nix
+++ b/pkgs/development/compilers/kotlin/default.nix
@@ -1,14 +1,14 @@
 { lib, stdenv, fetchurl, makeWrapper, jre, unzip }:
 
 let
-  version = "1.4.21";
+  version = "1.4.30";
 in stdenv.mkDerivation {
   inherit version;
   pname = "kotlin";
 
   src = fetchurl {
     url = "https://github.com/JetBrains/kotlin/releases/download/v${version}/kotlin-compiler-${version}.zip";
-    sha256 = "1ixnwrvgs14f9160d9d69r7w2dfp5cdwiwpk1ky0ps8nly8hjwj6";
+    sha256 = "sha256-ewquncpeqJnvBd7cCm/dbjWUUeVv8N0zVEQ7MgizGAA=";
   };
 
   propagatedBuildInputs = [ jre ] ;
