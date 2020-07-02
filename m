From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wasmtime: 0.17.0 -> 0.18.0
Date: Thu, 02 Jul 2020 23:08:44 +0000
Message-ID: <92104.patch.f16dc8aaf4c4@nixpkgs.nixlore.dev>
In-Reply-To: <92104@nixpkgs.nixlore.dev>
References: <92104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92104/commits/f16dc8aaf4c45354772e0b24ccac733da6f8e0e5
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bytecodealliance/wasmtime/releases/tag/v0.18.0
---
 pkgs/development/interpreters/wasmtime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
index 5e8cba94e1ab..120d1c29f31c 100644
--- a/pkgs/development/interpreters/wasmtime/default.nix
+++ b/pkgs/development/interpreters/wasmtime/default.nix
@@ -2,7 +2,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wasmtime";
-  version = "0.17.0";
+  version = "0.18.0";
 
   src = fetchFromGitHub {
     owner = "bytecodealliance";
@@ -12,7 +12,7 @@ rustPlatform.buildRustPackage rec {
     fetchSubmodules = true;
   };
 
-  cargoSha256 = "149nav392wf4sr50dpdlnvfq3vfrrl9lqgr98g5dyzfjrf5jbzm3";
+  cargoSha256 = "0r92jafxbji2sgc5a4syycsk705zcx4wqfwgg73sx568mfxkw225";
 
   nativeBuildInputs = [ python cmake clang ];
   buildInputs = [ llvmPackages.libclang ] ++
