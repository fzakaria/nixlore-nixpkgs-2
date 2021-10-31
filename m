From: "illustris" <rharikrishnan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update nixos/modules/virtualisation/proxmox-image.nix
Date: Sun, 31 Oct 2021 17:22:42 +0000
Message-ID: <144013.patch.60d87659425c@nixpkgs.nixlore.dev>
In-Reply-To: <144013@nixpkgs.nixlore.dev>
References: <144013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144013/commits/60d87659425cdc29342b8eacbb2098cc255f6865
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/virtualisation/proxmox-image.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/proxmox-image.nix b/nixos/modules/virtualisation/proxmox-image.nix
index 9ad5cd95e2fe..e8bb84accd57 100644
--- a/nixos/modules/virtualisation/proxmox-image.nix
+++ b/nixos/modules/virtualisation/proxmox-image.nix
@@ -74,7 +74,8 @@ with lib;
         default = "socket";
         example = "/dev/ttyS0";
         description = ''
-          Create a serial device inside the VM (n is 0 to 3), and pass through a host serial device (i.e. /dev/ttyS0), or create a unix socket on the host side (use qm terminal to open a terminal connection).
+          Create a serial device inside the VM (n is 0 to 3), and pass through a host serial device (i.e. /dev/ttyS0), 
+          or create a unix socket on the host side (use qm terminal to open a terminal connection).
         '';
       };
       agent = mkOption {
