From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.datrie: add build dependencies and improve derivation
Date: Mon, 07 Aug 2023 08:12:58 +0000
Message-ID: <247306.rc1285531469@nixpkgs.nixlore.dev>
In-Reply-To: <247306.rc1285167474@nixpkgs.nixlore.dev>
References: <247306@nixpkgs.nixlore.dev> <247306.rc1285167474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247306#discussion_r1285531469
X-GitHub-Login: tjni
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

Thank you for reviewing! That sounds good, I can sit on this change until I'm closer to pushing everything. For reference, https://github.com/NixOS/nixpkgs/pull/245509 is the overarching work.
