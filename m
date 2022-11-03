From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rccl: init at 2.12.10-5.3.1
Date: Thu, 03 Nov 2022 14:00:39 +0000
Message-ID: <197543.rc1012941144@nixpkgs.nixlore.dev>
In-Reply-To: <197543.patch.7e3f66a54827@nixpkgs.nixlore.dev>
References: <197543@nixpkgs.nixlore.dev> <197543.patch.7e3f66a54827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197543#discussion_r1012941144
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rccl/default.nix b/pkgs/development/libraries/rccl/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +, rocm-device-libs
> +, rocm-comgr
> +, rocm-smi
> +, hip
> +, gtest
> +, chrpath ? null
> +, buildTests ? false
> +, rocmVersion ? "5.3.1" # RCCL depends on specific ROCm versions per-release

Same as on the other PRs, use `hip.version` directly.
