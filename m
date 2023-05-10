From: "revol-xut" <revol-xut@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lingua-franca: 0.3.0 -> 0.4.0
Date: Wed, 10 May 2023 13:02:27 +0000
Message-ID: <231070.patch.c1ee77dc1ecf@nixpkgs.nixlore.dev>
In-Reply-To: <231070@nixpkgs.nixlore.dev>
References: <231070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231070/commits/c1ee77dc1ecf310e8ece040c4be9cfdf0e78c162
X-GitHub-Login: tanneberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/lingua-franca/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/lingua-franca/default.nix b/pkgs/development/compilers/lingua-franca/default.nix
index 5f5de16b44b8..4e2c6e32b554 100644
--- a/pkgs/development/compilers/lingua-franca/default.nix
+++ b/pkgs/development/compilers/lingua-franca/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "lfc";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchzip {
-    url = "https://github.com/lf-lang/lingua-franca/releases/download/v${version}/lfc_${version}.zip";
-    sha256 = "sha256-jSINlwHfSOPbti3LJTXpSk6lcUtwKfz7CMLtq2OuNns=";
+    url = "https://github.com/lf-lang/lingua-franca/releases/download/v${version}/lf-cli-${version}.zip";
+    sha256 = "sha256-LrAm77iPUlqVfRdYy2bZ4mim7DHIr5JxPdbrgxokGvc=";
   };
 
   buildInputs = [ jdk17_headless ];
