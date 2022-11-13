From: "PetarKirov" <PetarKirov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.05] linuxKernel.kernels.linux_5_19: drop
Date: Sun, 13 Nov 2022 14:21:54 +0000
Message-ID: <199754.rc1020911131@nixpkgs.nixlore.dev>
In-Reply-To: <199754.rc1020901028@nixpkgs.nixlore.dev>
References: <199754@nixpkgs.nixlore.dev> <199754.rc1020901028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199754#discussion_r1020911131
X-GitHub-Login: PetarKirov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -217,7 +217,7 @@ in {
>    zfsStable = common {
>      # check the release notes for compatible kernels
>      kernelCompatible = kernel.kernelOlder "5.20";
> -    latestCompatibleLinuxPackages = linuxPackages_5_19;
> +    latestCompatibleLinuxPackages = linuxPackages_5_15;

@Ma27 What's the worst thing that can happen if we keep an EOL-ed kernel version in Nixpkgs, until a ZFS version is released that supports a newer, stable kernel version?
