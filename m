From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/compilers/rust/clippy.nix
Date: Sun, 26 Dec 2021 10:49:53 +0000
Message-ID: <152211.patch.48ada62f8cc6@nixpkgs.nixlore.dev>
In-Reply-To: <152211@nixpkgs.nixlore.dev>
References: <152211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152211/commits/48ada62f8cc659a4e04f4e20fc2cc6a5af2c22c2
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/clippy.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/rust/clippy.nix b/pkgs/development/compilers/rust/clippy.nix
index 124539c23fc5..7ebdaa474ad6 100644
--- a/pkgs/development/compilers/rust/clippy.nix
+++ b/pkgs/development/compilers/rust/clippy.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage {
   #   (/private/tmp/nix-build-clippy-1.36.0.drv-0/rustc-1.36.0-src/src/librustc_llvm)
   doCheck = false;
 
-  postBuild = ''
+  preBuild = ''
     export CARGO_TARGET_DIR="$(pwd)/target"
   '';
 
