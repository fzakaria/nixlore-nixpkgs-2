From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zfs/zfsUnstable: 2.1.13/2.2.0-rc5 -> 2.2.0
Date: Sat, 21 Oct 2023 06:04:52 +0000
Message-ID: <261047.rc1367672091@nixpkgs.nixlore.dev>
In-Reply-To: <261047.patch.53bb653759a9@nixpkgs.nixlore.dev>
References: <261047@nixpkgs.nixlore.dev> <261047.patch.53bb653759a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261047#discussion_r1367672091
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -23,9 +23,9 @@ callPackage ./generic.nix args {
>    # IMPORTANT: Always use a tagged release candidate or commits from the
>    # zfs-<version>-staging branch, because this is tested by the OpenZFS
>    # maintainers.
> -  version = "2.2.0-rc5";
> +  version = "2.2.0";

https://github.com/openzfs/zfs/tree/zfs-2.2.1-staging

A staging branch now exists for the next release
