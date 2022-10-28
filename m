From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfsUnstable:_2.1.6_=E2=86=92_2.1.7-staging?=
Date: Fri, 28 Oct 2022 08:30:06 +0000
Message-ID: <197898.rc1007800077@nixpkgs.nixlore.dev>
In-Reply-To: <197898.patch.d89cbdcbe438@nixpkgs.nixlore.dev>
References: <197898@nixpkgs.nixlore.dev> <197898.patch.d89cbdcbe438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197898#discussion_r1007800077
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -17,6 +17,7 @@
>  
>  # for determining the latest compatible linuxPackages
>  , linuxPackages_5_19 ? pkgs.linuxKernel.packages.linux_5_19
> +, linuxPackages_6_0 ? pkgs.linuxKernel.packages.linux_5_20

Why did you change this to `linux_5_20`? That attribute doesn't even exist.
```suggestion
, linuxPackages_6_0 ? pkgs.linuxKernel.packages.linux_6_0
```
