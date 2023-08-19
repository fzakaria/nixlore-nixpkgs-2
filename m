From: "xanmod" <xanmod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2023-08-18
Date: Sat, 19 Aug 2023 10:03:09 +0000
Message-ID: <249861.rc1299166331@nixpkgs.nixlore.dev>
In-Reply-To: <249861.rc1297903625@nixpkgs.nixlore.dev>
References: <249861@nixpkgs.nixlore.dev> <249861.rc1297903625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249861#discussion_r1299166331
X-GitHub-Login: xanmod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -29,9 +29,9 @@ let
>        # AMD P-state driver
>        X86_AMD_PSTATE = lib.mkOverride 60 yes;
>  
> -      # Google's BBRv2 TCP congestion Control
> -      TCP_CONG_BBR2 = yes;
> -      DEFAULT_BBR2 = yes;
> +      # Google's BBRv3 TCP congestion Control

> @xanmod, could you announce when configuration options change so that downstrams such as us can adjust?

https://github.com/xanmod/linux/commit/HEAD
https://github.com/xanmod/linux/releases

> A list of non-mainline configuration options would also be great.

Diff the distro's stock kernel config to see the differences.
