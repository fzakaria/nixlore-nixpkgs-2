From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust: add mips64el-unknown-linux-gnuabi64 bootstrap hash
Date: Sat, 19 Mar 2022 21:43:41 +0000
Message-ID: <164901.patch.eb76a43703c8@nixpkgs.nixlore.dev>
In-Reply-To: <164901@nixpkgs.nixlore.dev>
References: <164901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164901/commits/eb76a43703c8fe7dcc8245b2f2120b9b854bdc90
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow up from c6108020ffa61b55d823f11da85c24566c582217
---
 pkgs/development/compilers/rust/1_59.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/rust/1_59.nix b/pkgs/development/compilers/rust/1_59.nix
index f3ded56c1be2..981258516554 100644
--- a/pkgs/development/compilers/rust/1_59.nix
+++ b/pkgs/development/compilers/rust/1_59.nix
@@ -52,6 +52,7 @@ import ./default.nix {
     aarch64-apple-darwin = "00b44985bc87e53c53d92622fb10226f09e9f25c79db48a77c0a769a36f83b1e";
     powerpc64le-unknown-linux-gnu = "b15baef702cbd6f0ea2bef7bf98ca7ce5644f2beb219028e8a12e7053da4c849";
     riscv64gc-unknown-linux-gnu = "d8ea2b11a4b24d1169fa3190127488b951b8bdef28293a4129ddd46c0ba9469b";
+    mips64el-unknown-linux-gnuabi64 = "4f03bc972ae784d4f66cfa77215b369723531e67f647de9f49ce9fc21e5691af";
   };
 
   selectRustPackage = pkgs: pkgs.rust_1_59;
