From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filesystems: add syntax to /etc/fstab header
Date: Thu, 03 Dec 2020 11:50:48 +0000
Message-ID: <105786.patch.3562533edc56@nixpkgs.nixlore.dev>
In-Reply-To: <105786@nixpkgs.nixlore.dev>
References: <105786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105786/commits/3562533edc568e156870d262490868e9f1bcafd4
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ubuntu displays it and it helps in case you forgot the syntax and dont want to consult the man
---
 nixos/modules/tasks/filesystems.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
index a055072f9c96..7883c5899a67 100644
--- a/nixos/modules/tasks/filesystems.nix
+++ b/nixos/modules/tasks/filesystems.nix
@@ -244,6 +244,8 @@ in
         #
         # To make changes, edit the fileSystems and swapDevices NixOS options
         # in your /etc/nixos/configuration.nix file.
+        #
+        # <file system> <mount point>   <type>  <options>       <dump>  <pass>
 
         # Filesystems.
         ${concatMapStrings (fs:
