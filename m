From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs/zfsUnstable: 2.1.13/2.2.0-rc5 -> 2.2.0
Date: Sat, 21 Oct 2023 16:21:42 +0000
Message-ID: <261047.rc1367755488@nixpkgs.nixlore.dev>
In-Reply-To: <261047.patch.53bb653759a9@nixpkgs.nixlore.dev>
References: <261047@nixpkgs.nixlore.dev> <261047.patch.53bb653759a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261047#discussion_r1367755488
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -23,9 +23,10 @@ callPackage ./generic.nix args {
>    # IMPORTANT: Always use a tagged release candidate or commits from the
>    # zfs-<version>-staging branch, because this is tested by the OpenZFS
>    # maintainers.
> -  version = "2.2.0-rc5";
> +  version = "2.2.1-unstable-2023-10-21";
> +  rev = "95785196f26e92d82cf4445654ba84e4a9671c57";

The comment says explicitly to use a ZFS staging ref, not a sha1 git object?
