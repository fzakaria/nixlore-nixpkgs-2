From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xanmod-kernels: add TT variant as dev
Date: Sat, 18 Jun 2022 16:55:08 +0000
Message-ID: <178165.rc900995592@nixpkgs.nixlore.dev>
In-Reply-To: <178165.patch.043dce77dca3@nixpkgs.nixlore.dev>
References: <178165@nixpkgs.nixlore.dev> <178165.patch.043dce77dca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178165#discussion_r900995592
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23420,6 +23420,8 @@ with pkgs;
>    # XanMod kernel
>    linuxPackages_xanmod = linuxKernel.packages.linux_xanmod;
>    linux_xanmod = linuxKernel.kernels.linux_xanmod;
> +  linuxPackages_xanmod_tt = linuxKernel.packages.linux_xanmod_tt;
> +  linux_xanmod_tt = linuxKernel.kernels.linux_xanmod_tt;

```suggestion
  linuxPackages_xanmod_dev = linuxKernel.packages.linux_xanmod_dev;
  linux_xanmod_dev = linuxKernel.kernels.linux_xanmod_dev;
```
