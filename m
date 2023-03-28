From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partition-manager: add indication for the nix option
Date: Tue, 28 Mar 2023 13:22:42 +0000
Message-ID: <222397.rc1150605479@nixpkgs.nixlore.dev>
In-Reply-To: <222397.patch.00afa18aff64@nixpkgs.nixlore.dev>
References: <222397@nixpkgs.nixlore.dev> <222397.patch.00afa18aff64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222397#discussion_r1150605479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/partition-manager/default.nix b/pkgs/tools/misc/partition-manager/default.nix
> @@ -62,6 +62,11 @@ in mkDerivation rec {
>  
>    meta = with lib; {
>      description = "KDE Partition Manager";
> +    longDescription = ''
> +      KDE Partition Manager is a utility to help you manage the disks, partitions, and file systems on your computer. It allows you to easily create, copy, move, delete, back up, restore, and resize them without losing data. It supports a large number of file systems, including ext2/3/4, btrfs, reiserfs, NTFS, FAT16/32, JFS, XFS and more.

```suggestion
      KDE Partition Manager is a utility to help you manage the disks, partitions, and file systems on your computer.
      It allows you to easily create, copy, move, delete, back up, restore, and resize them without losing data.
      It supports a large number of file systems, including ext2/3/4, btrfs, reiserfs, NTFS, FAT16/32, JFS, XFS and more.
```
