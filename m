From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2023-08-18
Date: Fri, 15 Sep 2023 20:01:36 +0000
Message-ID: <249861.rc1327729928@nixpkgs.nixlore.dev>
In-Reply-To: <249861.rc1297903625@nixpkgs.nixlore.dev>
References: <249861@nixpkgs.nixlore.dev> <249861.rc1297903625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249861#discussion_r1327729928
X-GitHub-Login: Atemu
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

Sorry for the late reply but yes, I will take a look this weekend @Kranzes.

@xanmod could you tell us whether there is some base config that you build upon so that we can gather the set of xanmod-specific config flags? Diffing our config against xanmod contains a lot of noise from things we just do differently in the regular kernel options.
