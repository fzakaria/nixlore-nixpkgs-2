From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.numpyro: 0.11.0 -> 0.12.1
Date: Wed, 09 Aug 2023 11:50:54 +0000
Message-ID: <246761.rc1288364618@nixpkgs.nixlore.dev>
In-Reply-To: <246761.rc1288359608@nixpkgs.nixlore.dev>
References: <246761@nixpkgs.nixlore.dev> <246761.rc1288359608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246761#discussion_r1288364618
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/funsor/default.nix b/pkgs/development/python-modules/funsor/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    nativeCheckInputs = [
> +      # Backend
> +      pyro-ppl
> +      torch
> +
> +      black
> +      flake8
> +      isort

Ok !
