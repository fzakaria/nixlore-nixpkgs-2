From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_sunlight: init at 6.1.21
Date: Sun, 19 Mar 2023 10:57:05 +0000
Message-ID: <221129.rc1141331934@nixpkgs.nixlore.dev>
In-Reply-To: <221129.rc1140030974@nixpkgs.nixlore.dev>
References: <221129@nixpkgs.nixlore.dev> <221129.rc1140030974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221129#discussion_r1141331934
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -241,6 +241,12 @@ in {
>      linux_xanmod_stable = xanmodKernels.main;
>      linux_xanmod_latest = xanmodKernels.main;
>  
> +    sunlightKernels = callPackage ../os-specific/linux/kernel/sunlight-kernels.nix {
> +      kernelPatches = [];

I checked how it looks in xanmod and zen, in the patch area(kernelPatches), I made an update for this aspect.
