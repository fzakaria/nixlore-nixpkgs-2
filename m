From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsUnstable: 2.1.13 -> 2.2.0-rc4
Date: Sun, 08 Oct 2023 20:53:31 +0000
Message-ID: <246163.rc1349775364@nixpkgs.nixlore.dev>
In-Reply-To: <246163.rc1349760578@nixpkgs.nixlore.dev>
References: <246163@nixpkgs.nixlore.dev> <246163.rc1349760578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246163#discussion_r1349775364
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -16,17 +16,16 @@ callPackage ./generic.nix args {
>      else kernel.kernelOlder "6.2";
>  
>    latestCompatibleLinuxPackages = if stdenv'.isx86_64 || removeLinuxDRM
> -    then linuxKernel.packages.linux_6_4
> -    else linuxKernel.packages.linux_6_1;
> +  then linuxKernel.packages.linux_6_4
> +  else linuxKernel.packages.linux_6_1;

Why are you nitpicking a formatting inconsistency 3 weeks after a PR was merged?
