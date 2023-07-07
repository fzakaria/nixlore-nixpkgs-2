From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.dagger-io: init at 0.6.1
Date: Fri, 07 Jul 2023 02:21:16 +0000
Message-ID: <236916.rc1255142471@nixpkgs.nixlore.dev>
In-Reply-To: <236916.rc1246568374@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev> <236916.rc1246568374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916#discussion_r1255142471
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    beartype
> +    platformdirs
> +    typing-extensions
> +    rich
> +    typer
> +    strawberry-graphql
> +    shellingham
> +    colorama

We accidentally used `poetry-core` instead of `hatchling`, so `requirements.txt` may be loaded.

The upstream build-system is defined [here](https://github.com/dagger/dagger/blob/9ec0d6a9625c85655e8d82f241771470fe6998aa/sdk/python/pyproject.toml#L1-L3).
