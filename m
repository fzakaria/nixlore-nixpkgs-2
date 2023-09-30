From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.1.12 -> 2.1.13
Date: Sat, 30 Sep 2023 06:50:12 +0000
Message-ID: <257755.rc1341919881@nixpkgs.nixlore.dev>
In-Reply-To: <257755.rc1339664121@nixpkgs.nixlore.dev>
References: <257755@nixpkgs.nixlore.dev> <257755.rc1339664121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257755#discussion_r1341919881
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/stable.nix b/pkgs/os-specific/linux/zfs/stable.nix
> @@ -14,10 +14,11 @@ callPackage ./generic.nix args {
>    # check the release notes for compatible kernels
>    kernelCompatible =
>      if stdenv'.isx86_64 || removeLinuxDRM
> -    then kernel.kernelOlder "6.4"
> +    then kernel.kernelOlder "6.6"
>      else kernel.kernelOlder "6.2";
> -  latestCompatibleLinuxPackages = linuxKernel.packages.linux_6_1;
> +  latestCompatibleLinuxPackages = linuxKernel.packages.linux_6_5;

Yes.
