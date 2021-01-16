From: "Gabor Greif" <ggreif@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wasmtime: 0.28.0 -> 0.32.0
Date: Sat, 16 Jan 2021 21:52:27 +0000
Message-ID: <109571.patch.969fcef5c1ed@nixpkgs.nixlore.dev>
In-Reply-To: <109571@nixpkgs.nixlore.dev>
References: <109571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109571/commits/969fcef5c1eda8247345ebd0376b626ae6b9061f
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/wasmtime/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
index 3e8164ef2049..02b7cdeaca81 100644
--- a/pkgs/development/interpreters/wasmtime/default.nix
+++ b/pkgs/development/interpreters/wasmtime/default.nix
@@ -2,17 +2,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "wasmtime";
-  version = "0.28.0";
+  version = "0.32.0";
 
   src = fetchFromGitHub {
     owner = "bytecodealliance";
     repo = pname;
     rev = "v${version}";
-    sha256 = "12d993yjzmji6vji7j9dzy9z72hgk9xs5x1c9hykli6mayxmc1q0";
+    sha256 = "sha256-iko2G2cUIQYv7Sia8fLtb7d6XCbpOKz31ST62eE19B0";
     fetchSubmodules = true;
   };
 
-  cargoSha256 = "1n5wgakx0mk468p3w9nnkcfmyy26gk8kkchdiy70sfbf4846x7cl";
+  cargoSha256 = "sha256-z8x004BbRWi9cRf2I27uiFuu2Jnr1Z3Ey992S5hdyNs";
 
   nativeBuildInputs = [ python cmake clang ];
   buildInputs = [ llvmPackages.libclang ] ++
