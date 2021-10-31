From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Update nixos/modules/virtualisation/proxmox-image.nix
Date: Sun, 31 Oct 2021 17:22:45 +0000
Message-ID: <144013.patch.9c3ce249708e@nixpkgs.nixlore.dev>
In-Reply-To: <144013@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013/commits/9c3ce249708e988ca6b71f9e4fa4a7e6c7c38f56
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/proxmox-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
index 3ffa8d91dd0f..c537d5aed447 100644
--- a/nixos/modules/virtualisation/proxmox-image.nix
+++ b/nixos/modules/virtualisation/proxmox-image.nix
@@ -75,7 +75,7 @@ with lib;
         default = "socket";
         example = "/dev/ttyS0";
         description = ''
-          Create a serial device inside the VM (n is 0 to 3), and pass through a host serial device (i.e. /dev/ttyS0), 
+          Create a serial device inside the VM (n is 0 to 3), and pass through a host serial device (i.e. /dev/ttyS0),
           or create a unix socket on the host side (use qm terminal to open a terminal connection).
         '';
       };
