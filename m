From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust: add riscv64gc-unknown-linux-musl
Date: Wed, 28 Dec 2022 23:05:32 +0000
Message-ID: <208169.patch.cdbe7388aa46@nixpkgs.nixlore.dev>
In-Reply-To: <208169@nixpkgs.nixlore.dev>
References: <208169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208169/commits/cdbe7388aa46df3b3daa5910ab975cb9f6698b7b
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/rust/1_65.nix        | 1 +
 pkgs/development/compilers/rust/print-hashes.sh | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/rust/1_65.nix b/pkgs/development/compilers/rust/1_65.nix
index 5b2397b5de48..786ecbb71590 100644
--- a/pkgs/development/compilers/rust/1_65.nix
+++ b/pkgs/development/compilers/rust/1_65.nix
@@ -52,6 +52,7 @@ import ./default.nix {
     aarch64-apple-darwin = "e1a37dc5991304716e260144311fd291d8fb514042e45c244c582b3454477038";
     powerpc64le-unknown-linux-gnu = "9d4591033eac22093d107991a68fffccea087b26bb54115d46cc544fbf5ef66c";
     riscv64gc-unknown-linux-gnu = "f63981d9c1057cb20cf30871757d42475a1cd0c187b3dcce5fabb0cce0f80c5b";
+    riscv64gc-unknown-linux-musl = "";
     mips64el-unknown-linux-gnuabi64 = "47488e4c53cca5c99b5837474a880f6c2368a7fe8368560dd8077bddb94959b5";
   };
 
diff --git a/pkgs/development/compilers/rust/print-hashes.sh b/pkgs/development/compilers/rust/print-hashes.sh
index dd2c116a341b..5f856423f8fa 100755
--- a/pkgs/development/compilers/rust/print-hashes.sh
+++ b/pkgs/development/compilers/rust/print-hashes.sh
@@ -19,6 +19,7 @@ PLATFORMS=(
   aarch64-apple-darwin
   powerpc64le-unknown-linux-gnu
   riscv64gc-unknown-linux-gnu
+  riscv64gc-unknown-linux-musl
   mips64el-unknown-linux-gnuabi64
 )
 BASEURL=https://static.rust-lang.org/dist
