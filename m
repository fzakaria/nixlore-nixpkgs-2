From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.1.0 -> unstable-2021-08-30
Date: Tue, 31 Aug 2021 16:15:35 +0000
Message-ID: <136299.rc699479733@nixpkgs.nixlore.dev>
In-Reply-To: <136299.rc699468346@nixpkgs.nixlore.dev>
References: <136299@nixpkgs.nixlore.dev> <136299.rc699468346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136299#discussion_r699479733
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -210,13 +210,14 @@ in {
> [...]
>      # check the release notes for compatible kernels
> -    kernelCompatible = kernel.kernelAtLeast "3.10" && kernel.kernelOlder "5.14";
> +    kernelCompatible = kernel.kernelAtLeast "3.10" && kernel.kernelOlder "5.15";
>      latestCompatibleLinuxPackages = linuxPackages_5_13;
>  
>      # this package should point to a version / git revision compatible with the latest kernel release
> -    version = "2.1.0";
> +    version = "unstable-2021-08-30";

The more common idiom in nixpkgs is `unstable-YYYY-MM-DD`.
