From: "David Houston" <houstdav000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] nixos/virtualisation/linode-image: Remove comments
Date: Mon, 17 Jan 2022 22:33:44 +0000
Message-ID: <155426.patch.0f367d483d37@nixpkgs.nixlore.dev>
In-Reply-To: <155426@nixpkgs.nixlore.dev>
References: <155426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155426/commits/0f367d483d3772b51fb2003ed1fafad2374ae3aa
X-GitHub-Login: cyntheticfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove some redundant comments for immediately evident config.
---
 nixos/modules/virtualisation/linode-config.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/virtualisation/linode-config.nix b/nixos/modules/virtualisation/linode-config.nix
index 4fd224efc91a..52d4bb68c9f1 100644
--- a/nixos/modules/virtualisation/linode-config.nix
+++ b/nixos/modules/virtualisation/linode-config.nix
@@ -3,7 +3,6 @@ with lib;
 {
   imports = [ ../profiles/qemu-guest.nix ];
 
-  # Allow Root logins only using SSH keys
   services.openssh = {
     enable = true;
 
@@ -11,7 +10,6 @@ with lib;
     passwordAuthentication = mkDefault false;
   };
 
-  # Set networking config
   networking = {
     usePredictableInterfaceNames = false;
     useDHCP = false;
