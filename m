From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: add pkgsCross.powernv.linux_latest to tests.cross.sanity
Date: Fri, 28 Jul 2023 22:37:50 +0000
Message-ID: <245970.patch.eb12a42282c0@nixpkgs.nixlore.dev>
In-Reply-To: <245970@nixpkgs.nixlore.dev>
References: <245970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245970/commits/eb12a42282c03bb66e79b1895a1ff120ff5410c3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cross/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index 46bb3c8d522d..5f326967a3d0 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -133,6 +133,7 @@ let
     pkgs.pkgsMusl.stdenv
     pkgs.pkgsLLVM.stdenv
     pkgs.pkgsStatic.bash
+    pkgs.pkgsCross.powernv.linux_latest
     pkgs.pkgsCross.arm-embedded.stdenv
     pkgs.pkgsCross.m68k.stdenv
     pkgs.pkgsCross.aarch64-multiplatform.pkgsBuildTarget.gcc
