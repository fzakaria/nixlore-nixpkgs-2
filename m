From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocprim: init at 2.11.0-5.3.1
Date: Thu, 03 Nov 2022 14:01:58 +0000
Message-ID: <197337.rc1012942969@nixpkgs.nixlore.dev>
In-Reply-To: <197337.patch.04ee95fb15b0@nixpkgs.nixlore.dev>
References: <197337@nixpkgs.nixlore.dev> <197337.patch.04ee95fb15b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197337#discussion_r1012942969
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocprim/default.nix b/pkgs/development/libraries/rocprim/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +, rocm-device-libs
> +, rocm-comgr
> +, hip
> +, gtest ? null
> +, gbenchmark ? null
> +, buildTests ? false
> +, buildBenchmarks ? false
> +, rocmVersion ? "5.3.1" # rocPRIM depends on specific ROCm versions per-release

Same as on the other PRs, use `hip.version` directly.
