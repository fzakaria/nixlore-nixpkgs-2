From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.astropy-healpix: skip test_interpolate_bilinear_skycoord
Date: Mon, 13 Feb 2023 22:47:24 +0000
Message-ID: <215419.rc1105096294@nixpkgs.nixlore.dev>
In-Reply-To: <215419.rc1105084608@nixpkgs.nixlore.dev>
References: <215419@nixpkgs.nixlore.dev> <215419.rc1105084608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215419#discussion_r1105096294
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/astropy-healpix/default.nix b/pkgs/development/python-modules/astropy-healpix/default.nix
> @@ -36,6 +36,10 @@ buildPythonPackage rec {
>      hypothesis
>    ];
>  
> +  disabledTests = [
> +    "test_interpolate_bilinear_skycoord"

Is it good now?
