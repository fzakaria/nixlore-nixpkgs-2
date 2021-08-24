From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ZFS: expand on boot
Date: Tue, 24 Aug 2021 14:47:12 +0000
Message-ID: <135568.rc694924598@nixpkgs.nixlore.dev>
In-Reply-To: <135568.patch.4bb4bcc30c7f@nixpkgs.nixlore.dev>
References: <135568@nixpkgs.nixlore.dev> <135568.patch.4bb4bcc30c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135568#discussion_r694924598
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -609,6 +620,74 @@ in
> [...]
> +        #
> +        # It will also try to `online -e` the pool itself and every
> +        # vdev. This will print otherwise harmless errors.
> +        #
> +        # ZFS has no way of enumerating _just_ devices in a pool in a way
> +        # that `zpool online -e` supports.
> +        #
> +        # See: https://github.com/openzfs/zfs/issues/12505

re https://github.com/openzfs/zfs/issues/12505
