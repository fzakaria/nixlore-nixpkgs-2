From: "pokon548" <pokon548@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zulu8: 8.68.0.19 -> 8.72.0.17
Date: Sat, 19 Aug 2023 08:31:22 +0000
Message-ID: <250144.patch.843430e78e23@nixpkgs.nixlore.dev>
In-Reply-To: <250144@nixpkgs.nixlore.dev>
References: <250144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250144/commits/843430e78e23096817de24abef22ef00cc4bd41a
X-GitHub-Login: pokon548
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/zulu/8.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/zulu/8.nix b/pkgs/development/compilers/zulu/8.nix
index ed4d529ebd51..ed2969f0383c 100644
--- a/pkgs/development/compilers/zulu/8.nix
+++ b/pkgs/development/compilers/zulu/8.nix
@@ -21,15 +21,15 @@
 }:
 
 let
-  version = "8.68.0.19";
-  openjdk = "8.0.362";
+  version = "8.72.0.17";
+  openjdk = "8.0.382";
 
-  sha256_linux = "sha256-jNty0iJoXG+sp7v2fGCrwZWCSZfQ4tkYe8ERixQMKL0=";
-  sha256_darwin = "sha256-3/P3puM6a7tCHP5eZM6IzbdPrqnhY1dTa7QWss9M08M=";
+  sha256_linux = "sha256-exWlbyrgBb7aD4daJps9qtFP+hKWkwbMdFR4OFslupY=";
+  sha256_darwin = "sha256-3dTPIPGUeT6nb3gncNvEa4VTRyQIBJpp8oZadrT2ToE=";
 
   platform = if stdenv.isDarwin then "macosx" else "linux";
   hash = if stdenv.isDarwin then sha256_darwin else sha256_linux;
-  extension = if stdenv.isDarwin then "zip" else "tar.gz";
+  extension = "tar.gz";
 
   runtimeDependencies = [
     cups
