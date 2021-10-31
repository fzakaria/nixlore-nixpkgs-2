From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] Update nixos/modules/virtualisation/proxmox-image.nix
Date: Sun, 31 Oct 2021 17:22:44 +0000
Message-ID: <144013.patch.30470af111b3@nixpkgs.nixlore.dev>
In-Reply-To: <144013@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013/commits/30470af111b354bb53afeba20d27a8a90ac9532e
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/virtualisation/proxmox-image.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
index acd0b7d2364b..3ffa8d91dd0f 100644
--- a/nixos/modules/virtualisation/proxmox-image.nix
+++ b/nixos/modules/virtualisation/proxmox-image.nix
@@ -19,7 +19,8 @@ with lib;
         default = "virtio-scsi-pci";
         example = "lsi";
         description = ''
-          SCSI controller type. Must be one of the supported values given in <link xlink:href="https://pve.proxmox.com/wiki/Qemu/KVM_Virtual_Machines"/>
+          SCSI controller type. Must be one of the supported values given in
+          <link xlink:href="https://pve.proxmox.com/wiki/Qemu/KVM_Virtual_Machines"/>
         '';
       };
       virtio0 = mkOption {
