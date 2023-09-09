From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.catboost: 1.0.5 -> 1.2.2; build with cmake
Date: Sat, 09 Sep 2023 00:59:05 +0000
Message-ID: <235226.rc1320446381@nixpkgs.nixlore.dev>
In-Reply-To: <235226.rc1259903688@nixpkgs.nixlore.dev>
References: <235226@nixpkgs.nixlore.dev> <235226.rc1259903688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1320446381
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/catboost/default.nix b/pkgs/development/libraries/catboost/default.nix
> @@ -0,0 +1,114 @@
> [...]
> +, ninja
> +, openssl
> +, python3
> +, ragel
> +, yasm
> +, zlib
> +, cudaSupport ? config.cudaSupport or false
> +, cudaPackages ? {}

I'm not sure if this is necessary.
I followed the [CUDA documentation](https://nixos.org/manual/nixpkgs/stable/#cuda).
