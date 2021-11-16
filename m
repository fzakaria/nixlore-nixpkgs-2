From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfs: unlock for 5.15"
Date: Tue, 16 Nov 2021 22:36:17 +0000
Message-ID: <146310.rc750717189@nixpkgs.nixlore.dev>
In-Reply-To: <146310.rc750712844@nixpkgs.nixlore.dev>
References: <146310@nixpkgs.nixlore.dev> <146310.rc750712844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146310#discussion_r750717189
X-GitHub-Login: TredwellGit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -215,8 +215,8 @@ in {
>    # to be adapted
>    zfsStable = common {
>      # check the release notes for compatible kernels
> -    kernelCompatible = kernel.kernelAtLeast "3.10" && kernel.kernelOlder "5.16";
> -    latestCompatibleLinuxPackages = linuxPackages_5_15;
> +    kernelCompatible = kernel.kernelAtLeast "3.10" && kernel.kernelOlder "5.15";
> +    latestCompatibleLinuxPackages = linuxPackages_5_14;

https://github.com/NixOS/nixpkgs/pull/126980
