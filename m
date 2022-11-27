From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocsolver: init at (WIP)
Date: Sun, 27 Nov 2022 20:31:20 +0000
Message-ID: <202705.rc1033005666@nixpkgs.nixlore.dev>
In-Reply-To: <202705.patch.70dec90b31b6@nixpkgs.nixlore.dev>
References: <202705@nixpkgs.nixlore.dev> <202705.patch.70dec90b31b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202705#discussion_r1033005666
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocsolver/default.nix b/pkgs/development/libraries/rocsolver/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +, rocblas
> +, hip
> +, fmt
> +, gtest ? null
> +, gbenchmark ? null
> +, buildTests ? false
> +, buildBenchmarks ? false
> +, gpuTargets ? null # gpuTargets = [ "gfx803" "gfx900" "gfx906:xnack-" ]

This should be checked
