From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] openstack-config: note the image metadata needed to boot a uefi image
Date: Fri, 08 Apr 2022 17:22:14 +0000
Message-ID: <167902.patch.d99f30137492@nixpkgs.nixlore.dev>
In-Reply-To: <167902@nixpkgs.nixlore.dev>
References: <167902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167902/commits/d99f30137492749eb011f01b5fcd3c29fd411825
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/openstack-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/virtualisation/openstack-config.nix b/nixos/modules/virtualisation/openstack-config.nix
index f7806228c653..af4f57466109 100644
--- a/nixos/modules/virtualisation/openstack-config.nix
+++ b/nixos/modules/virtualisation/openstack-config.nix
@@ -1,5 +1,8 @@
 { config, pkgs, lib, ... }:
 
+# image metadata:
+# hw_firmware_type=uefi
+
 let
   inherit (lib) mkIf mkDefault;
   cfg = config.openstack;
