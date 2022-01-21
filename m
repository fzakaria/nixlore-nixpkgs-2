From: "simeoncarstens" <simeoncarstens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.tensorflow-probability: 0.8.0 -> 0.15.0
Date: Fri, 21 Jan 2022 14:56:33 +0000
Message-ID: <156027.rc789726778@nixpkgs.nixlore.dev>
In-Reply-To: <156027.rc789511976@nixpkgs.nixlore.dev>
References: <156027@nixpkgs.nixlore.dev> <156027.rc789511976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156027#discussion_r789726778
X-GitHub-Login: simeoncarstens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
> @@ -9,12 +9,13 @@
> [...]
>  , setuptools
> -, tensorflow-probability
> +# , tensorflow-probability (used by disabled tests)
>  , xarray
> -#, h5py (used by disabled tests)
> -#, pymc3 (broken)
> +, h5py
> +#, pymc3

I added / cleaned up some of the comments. Hope it's all clearer now.
