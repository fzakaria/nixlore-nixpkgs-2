From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] test.cross.sanity: add pkgsCross.s390.stdenv
Date: Sat, 15 Jul 2023 09:42:57 +0000
Message-ID: <243620.patch.c64234dc6dd7@nixpkgs.nixlore.dev>
In-Reply-To: <243620@nixpkgs.nixlore.dev>
References: <243620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243620/commits/c64234dc6dd72a61d6e44cfd9d897ebf046c8677
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cross/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index f31d6aefbdda..99c24f02c5df 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -139,6 +139,7 @@ let
     pkgs.pkgsCross.mips64el-linux-gnuabi64.stdenv
     pkgs.pkgsCross.mips64el-linux-gnuabin32.stdenv
     pkgs.pkgsCross.mingwW64.stdenv
+    pkgs.pkgsCross.s390.stdenv
   ];
 
 in {
