From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/filesystems/btrfs-progs/default.nix
Date: Tue, 24 May 2022 21:25:28 +0000
Message-ID: <174323.patch.89fb11befe4c@nixpkgs.nixlore.dev>
In-Reply-To: <174323@nixpkgs.nixlore.dev>
References: <174323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174323/commits/89fb11befe4c7b2c2a1965a18a96761623e37fb7
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/btrfs-progs/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/filesystems/btrfs-progs/default.nix b/pkgs/tools/filesystems/btrfs-progs/default.nix
index bc42b7f7c830..b5041c3307db 100644
--- a/pkgs/tools/filesystems/btrfs-progs/default.nix
+++ b/pkgs/tools/filesystems/btrfs-progs/default.nix
@@ -4,7 +4,6 @@
 , acl, attr, e2fsprogs, libuuid, lzo, udev, zlib
 , runCommand, btrfs-progs
 , gitUpdater
-
 , udevSupport ? true
 }:
 
