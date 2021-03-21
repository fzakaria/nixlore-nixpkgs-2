From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure-maps: fix
Date: Sun, 21 Mar 2021 00:48:21 +0000
Message-ID: <117045.rc598201087@nixpkgs.nixlore.dev>
In-Reply-To: <117045.rc598182043@nixpkgs.nixlore.dev>
References: <117045@nixpkgs.nixlore.dev> <117045.rc598182043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117045#discussion_r598201087
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2640,6 +2640,8 @@ in {
>  
>    geojson-client = callPackage ../development/python-modules/geojson-client { };
>  
> +  geomag = callPackage ../development/python-modules/geomag { };

Maybe we should encourage rinigus to publish it on PyPI.
It seems like the data bundled with the package is outdated in older versions and that's the only thing this fork updates. Hence it doesn't seem problematic.
