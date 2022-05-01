From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] nixos/systemd-boot: remove deprecrated grub config
Date: Sun, 01 May 2022 15:25:43 +0000
Message-ID: <171149.patch.e8c989faa2af@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149/commits/e8c989faa2af0da284bc0b40d634d7855ebe6c5d
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index c07567ec82ea..0b200a92a470 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -259,8 +259,6 @@ in {
         }
       ]) (builtins.attrNames cfg.extraFiles);
 
-    boot.loader.grub.enable = mkDefault false;
-
     boot.loader.supportsInitrdSecrets = true;
 
     boot.loader.systemd-boot.extraFiles = mkMerge [
