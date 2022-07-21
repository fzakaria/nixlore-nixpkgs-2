From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] xanmod-kernels: update and init tt
Date: Thu, 21 Jul 2022 21:43:07 +0000
Message-ID: <182372.rc927125790@nixpkgs.nixlore.dev>
In-Reply-To: <182372.patch.b3d53dee19d3@nixpkgs.nixlore.dev>
References: <182372@nixpkgs.nixlore.dev> <182372.patch.b3d53dee19d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182372#discussion_r927125790
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -218,22 +218,17 @@ in {
> [...]
>      }).lqx;
>  
> -    # This contains both the STABLE and EDGE variants of the XanMod kernel
> -    xanmodKernels = callPackage ../os-specific/linux/kernel/xanmod-kernels.nix;
> -
> -    linux_xanmod = (xanmodKernels {
> +    # This contains the variants of the XanMod kernel
> +    xanmodKernels = callPackage ../os-specific/linux/kernel/xanmod-kernels.nix {i

trailing `i` here
