From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] nixos/installer/sd-card/sd-image-riscv64-qemu: remove deprecrated grub config
Date: Sun, 01 May 2022 15:25:39 +0000
Message-ID: <171149.patch.d01c24c5dc73@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149/commits/d01c24c5dc739c728f93cd2f63c75894bd69d20f
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/installer/sd-card/sd-image-riscv64-qemu.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/installer/sd-card/sd-image-riscv64-qemu.nix b/nixos/modules/installer/sd-card/sd-image-riscv64-qemu.nix
index a3e30768da45..036c27ea84cf 100644
--- a/nixos/modules/installer/sd-card/sd-image-riscv64-qemu.nix
+++ b/nixos/modules/installer/sd-card/sd-image-riscv64-qemu.nix
@@ -9,7 +9,6 @@
   ];
 
   boot.loader = {
-    grub.enable = false;
     generic-extlinux-compatible = {
       enable = true;
 
