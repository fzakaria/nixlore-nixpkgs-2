From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kotlin: 1.8.10 -> 1.8.20
Date: Sun, 09 Apr 2023 15:04:32 +0000
Message-ID: <225439.patch.5934d979182b@nixpkgs.nixlore.dev>
In-Reply-To: <225439@nixpkgs.nixlore.dev>
References: <225439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225439/commits/5934d979182b3532a568562a73b6c12010ae1a86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/kotlin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/kotlin/default.nix b/pkgs/development/compilers/kotlin/default.nix
index a07e724cbd7a..ece3d52338b5 100644
--- a/pkgs/development/compilers/kotlin/default.nix
+++ b/pkgs/development/compilers/kotlin/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "kotlin";
-  version = "1.8.10";
+  version = "1.8.20";
 
   src = fetchurl {
     url = "https://github.com/JetBrains/kotlin/releases/download/v${version}/kotlin-compiler-${version}.zip";
-    hash = "sha256-TD+nvBu57zBYojGdi8w7cZYHn4jpL9zY0wSkb0trV4c=";
+    hash = "sha256-EN90w8bi6v1MelVyNS03y+QXdJluQt5icCPLTIK1CuQ=";
   };
 
   propagatedBuildInputs = [ jre ] ;
