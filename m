From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.datrie: add build dependencies and improve derivation
Date: Tue, 08 Aug 2023 11:48:55 +0000
Message-ID: <247306.rc1287003896@nixpkgs.nixlore.dev>
In-Reply-To: <247306.rc1285167474@nixpkgs.nixlore.dev>
References: <247306@nixpkgs.nixlore.dev> <247306.rc1285167474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247306#discussion_r1287003896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datrie/default.nix b/pkgs/development/python-modules/datrie/default.nix
> @@ -17,17 +19,24 @@ buildPythonPackage rec {
> [...]
> +      url = "https://github.com/pytries/datrie/commit/c67d07cb7cf6c05e20e9e750452ffd35b1a2cfbf.patch";
> +      hash = "sha256-QEj4+PihO//e7daK5FIf81sItQihfOR6jzI1VSVrFTM=";
> +    })
> +  ];
> +
>    nativeBuildInputs = [
>      setuptools
> +    wheel

This is already required and just through some impurities already in the build environment, see https://github.com/pytries/datrie/blob/master/pyproject.toml#L4
