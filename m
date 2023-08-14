From: "Samuel Dionne-Riel" <samuel@dionne-riel.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] nixos/iso-image: Drop all unneeded FS modules
Date: Mon, 14 Aug 2023 23:52:51 +0000
Message-ID: <249218.patch.47ae07a23fde@nixpkgs.nixlore.dev>
In-Reply-To: <249218@nixpkgs.nixlore.dev>
References: <249218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249218/commits/47ae07a23fdea96595a50033d6a8bff9341ff9e4
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not like the iso-image will be anything else than isohybrid
FAT+iso9660...
---
 nixos/modules/installer/cd-dvd/iso-image.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
index 2be7020cb8b2..ee38d41982a4 100644
--- a/nixos/modules/installer/cd-dvd/iso-image.nix
+++ b/nixos/modules/installer/cd-dvd/iso-image.nix
@@ -260,12 +260,6 @@ let
       "iso9660"
       "part_gpt"
       "part_msdos"
-      "exfat"
-      "ext2"
-      "ntfs"
-      "btrfs"
-      "hfsplus"
-      "udf"
 
       # Basic stuff
       "normal"
