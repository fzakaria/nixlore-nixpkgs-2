From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: skip fsck for bind mounts
Date: Tue, 12 Jul 2022 12:16:07 +0000
Message-ID: <180008.rc918897546@nixpkgs.nixlore.dev>
In-Reply-To: <180008.rc912946871@nixpkgs.nixlore.dev>
References: <180008@nixpkgs.nixlore.dev> <180008.rc912946871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180008#discussion_r918897546
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems.nix b/nixos/modules/tasks/filesystems.nix
> @@ -280,7 +280,8 @@ in
>      environment.etc.fstab.text =
>        let
>          fsToSkipCheck = [ "none" "bindfs" "btrfs" "zfs" "tmpfs" "nfs" "vboxsf" "glusterfs" "apfs" ];

I'll do so in a different PR.
