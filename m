From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs.test.cross.sanity: add musl64-llvm tests
Date: Mon, 21 Aug 2023 20:33:12 +0000
Message-ID: <250612.patch.0716e49a5492@nixpkgs.nixlore.dev>
In-Reply-To: <250612@nixpkgs.nixlore.dev>
References: <250612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250612/commits/0716e49a5492378458a048836035d558ec207f50
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cross/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index ff83aedca1231..974c7ec999188 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -144,6 +144,8 @@ let
     pkgs.pkgsCross.mips64el-linux-gnuabi64.stdenv
     pkgs.pkgsCross.mips64el-linux-gnuabin32.stdenv
     pkgs.pkgsCross.mingwW64.stdenv
+    pkgs.pkgsCross.musl64.llvmPackages_16.clang.cc
+    pkgs.pkgsStatic.llvmPackages_16.clang.cc
   ];
 
 in {
