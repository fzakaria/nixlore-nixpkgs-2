From: "Jake Schurch" <jakeschurch.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update nixos/modules/virtualisation/proxmox-image.nix
Date: Sun, 30 Jul 2023 00:50:03 +0000
Message-ID: <246120.patch.d780bdf308c8@nixpkgs.nixlore.dev>
In-Reply-To: <246120@nixpkgs.nixlore.dev>
References: <246120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246120/commits/d780bdf308c8f6900c5ec09eaeb650a1d15cd427
X-GitHub-Login: jakeschurch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 nixos/modules/virtualisation/proxmox-image.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
index 4d1ee8e6143a..2685660fc922 100644
--- a/nixos/modules/virtualisation/proxmox-image.nix
+++ b/nixos/modules/virtualisation/proxmox-image.nix
@@ -95,8 +95,8 @@ with lib;
         '';
       };
 
-      additionalDiskSize = mkOption {
-        type = types.str;
+      additionalDiskSize = lib.mkOption {
+        type = lib.types.str;
         default = "512M";
         description = lib.mdDoc ''
           Additional disk space to be added to the image.
