From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastparquet: 0.5.0 -> 0.6.3
Date: Sat, 03 Jul 2021 19:56:42 +0000
Message-ID: <129140.rc663402713@nixpkgs.nixlore.dev>
In-Reply-To: <129140.patch.147ea7381f18@nixpkgs.nixlore.dev>
References: <129140@nixpkgs.nixlore.dev> <129140.patch.147ea7381f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129140#discussion_r663402713
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastparquet/default.nix b/pkgs/development/python-modules/fastparquet/default.nix
> @@ -1,27 +1,59 @@
> [...]
> +    lz4
> +    numba
> +    numpy
> +    pandas
> +    python-snappy
> +    thrift
> +    zstandard
> +    zstd

This is a lot of packages to propagate now. Upstream only lists five in its `requirements.txt`. Am I missing something?
