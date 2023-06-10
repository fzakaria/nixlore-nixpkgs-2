From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin: 1.8.21 -> 1.8.22
Date: Sat, 10 Jun 2023 06:57:14 +0000
Message-ID: <236985.patch.cf523bfa94ad@nixpkgs.nixlore.dev>
In-Reply-To: <236985@nixpkgs.nixlore.dev>
References: <236985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236985/commits/cf523bfa94adf32360e10baba5fe5fd5203d9bbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/kotlin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/kotlin/default.nix b/pkgs/development/compilers/kotlin/default.nix
index 39632457687e..fc142c039880 100644
--- a/pkgs/development/compilers/kotlin/default.nix
+++ b/pkgs/development/compilers/kotlin/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "kotlin";
-  version = "1.8.21";
+  version = "1.8.22";
 
   src = fetchurl {
     url = "https://github.com/JetBrains/kotlin/releases/download/v${version}/kotlin-compiler-${version}.zip";
-    sha256 = "1mwggqll6117sw5ldkl1kmlp6mh9z36jhb6r0hnljryhk9bcahvf";
+    sha256 = "sha256-kfUP4lye37HnmuH+Lt6F+kco9/SwWHZEpO7kAlLN+qY=";
   };
 
   propagatedBuildInputs = [ jre ] ;
