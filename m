From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hipcub: init at 2.12.0-5.3.1
Date: Thu, 03 Nov 2022 14:01:11 +0000
Message-ID: <197342.rc1012941992@nixpkgs.nixlore.dev>
In-Reply-To: <197342.patch.6253a1ef8554@nixpkgs.nixlore.dev>
References: <197342@nixpkgs.nixlore.dev> <197342.patch.6253a1ef8554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197342#discussion_r1012941992
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/hipcub/default.nix b/pkgs/development/libraries/hipcub/default.nix
> @@ -0,0 +1,94 @@
> [...]
> +, rocm-comgr
> +, rocprim
> +, hip
> +, gtest ? null
> +, gbenchmark ? null
> +, buildTests ? false
> +, buildBenchmarks ? false
> +, rocmVersion ? "5.3.1" # hipCUB depends on specific ROCm versions per-release

Same as on the other PRs, use `hip.version` directly.
