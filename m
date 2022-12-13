From: "Jose Cardoso" <65740649+asininemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/profiles/base.nix: add nvme-cli
Date: Tue, 13 Dec 2022 15:45:23 +0000
Message-ID: <205927.patch.c2723da1eab1@nixpkgs.nixlore.dev>
In-Reply-To: <205927@nixpkgs.nixlore.dev>
References: <205927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205927/commits/c2723da1eab107dfd70e09363ffe61424db91f0b
X-GitHub-Login: asininemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/base.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/profiles/base.nix b/nixos/modules/profiles/base.nix
index eebc0df1040c..616b2470dcb4 100644
--- a/nixos/modules/profiles/base.nix
+++ b/nixos/modules/profiles/base.nix
@@ -42,6 +42,7 @@
     pkgs.smartmontools # for diagnosing hard disks
     pkgs.pciutils
     pkgs.usbutils
+    pkgs.nvme-cli
 
     # Tools to create / manipulate filesystems.
     pkgs.ntfsprogs # for resizing NTFS partitions
