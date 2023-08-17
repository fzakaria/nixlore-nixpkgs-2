From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.scikit-image: 0.19.3 -> 0.21.0
Date: Thu, 17 Aug 2023 08:03:01 +0000
Message-ID: <249674.rc1296832241@nixpkgs.nixlore.dev>
In-Reply-To: <249674.rc1296816882@nixpkgs.nixlore.dev>
References: <249674@nixpkgs.nixlore.dev> <249674.rc1296816882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249674#discussion_r1296832241
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scikit-image/default.nix b/pkgs/development/python-modules/scikit-image/default.nix
> @@ -3,53 +3,98 @@
> [...]
> +        cloudpickle
> +        dask
> +        matplotlib
> +        pooch
> +        pyamg
> +        scikit-learn
> +        simpleitk
> +      ] ++ dask.optoinals-dependencies.array;

good catch, thanks!
