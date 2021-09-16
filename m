From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.zfs: 2.1.0 -> 2.1.1
Date: Thu, 16 Sep 2021 18:22:24 +0000
Message-ID: <138168.rc710368266@nixpkgs.nixlore.dev>
In-Reply-To: <138168.patch.af69a713958c@nixpkgs.nixlore.dev>
References: <138168@nixpkgs.nixlore.dev> <138168.patch.af69a713958c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138168#discussion_r710368266
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -207,13 +207,13 @@ in {
>    # to be adapted
>    zfsStable = common {
>      # check the release notes for compatible kernels
> -    kernelCompatible = kernel.kernelAtLeast "3.10" && kernel.kernelOlder "5.14";
> +    kernelCompatible = kernel.kernelAtLeast "3.10" && kernel.kernelOlder "5.15";
>      latestCompatibleLinuxPackages = linuxPackages_5_13;

```suggestion
    latestCompatibleLinuxPackages = linuxPackages_5_14;
```
