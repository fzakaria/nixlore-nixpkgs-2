From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.datrie: add build dependencies and improve derivation
Date: Sun, 06 Aug 2023 07:28:19 +0000
Message-ID: <247306.rc1285167474@nixpkgs.nixlore.dev>
In-Reply-To: <247306.patch.5498420aa018@nixpkgs.nixlore.dev>
References: <247306@nixpkgs.nixlore.dev> <247306.patch.5498420aa018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247306#discussion_r1285167474
X-GitHub-Login: nlewo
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

I don't think we should add a not used yet dependency. Also, adding it when necessary will be a trivial task.
