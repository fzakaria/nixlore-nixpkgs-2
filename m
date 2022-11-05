From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] python3Packages.aiolifx-themes: init at v0.2.0
Date: Sat, 05 Nov 2022 12:18:37 +0000
Message-ID: <199687.rc1014628410@nixpkgs.nixlore.dev>
In-Reply-To: <199687.r1169401765@nixpkgs.nixlore.dev>
References: <199687@nixpkgs.nixlore.dev> <199687.r1169401765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199687#discussion_r1014628410
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiolifx-themes/default.nix b/pkgs/development/python-modules/aiolifx-themes/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    aiolifx
> +    typer
> +  ] ++ typer.optional-dependencies.all;
> +
> +  checkInputs = [
> +    async-timeout
> +    pytest
> +    pytest-cov

Let's substitute coverage away, we gain no benefit by running it.

https://github.com/Djelibeybi/aiolifx-themes/blob/main/pyproject.toml#L57
