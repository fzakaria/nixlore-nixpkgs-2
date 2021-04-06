From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-unstable: 2.0.4 -> 2.1.0-rc1
Date: Tue, 06 Apr 2021 07:16:22 +0000
Message-ID: <118616.rc607586208@nixpkgs.nixlore.dev>
In-Reply-To: <118616.patch.c219dd11e18e@nixpkgs.nixlore.dev>
References: <118616@nixpkgs.nixlore.dev> <118616.patch.c219dd11e18e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118616#discussion_r607586208
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -207,12 +207,12 @@ in {
>  
>    zfsUnstable = common {
>      # check the release notes for compatible kernels
> -    kernelCompatible = kernel.kernelAtLeast "3.10" && kernel.kernelOlder "5.12";
> +    kernelCompatible = kernel.kernelAtLeast "3.10" && kernel.kernelOlder "5.13";

```suggestion
    kernelCompatible = kernel.kernelAtLeast "3.10" && kernel.kernelOlder "5.12";
```
