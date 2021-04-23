From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gcsfs: init at 2021.04.0
Date: Fri, 23 Apr 2021 07:43:12 +0000
Message-ID: <120173.rc619009360@nixpkgs.nixlore.dev>
In-Reply-To: <120173.rc618969844@nixpkgs.nixlore.dev>
References: <120173@nixpkgs.nixlore.dev> <120173.rc618969844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120173#discussion_r619009360
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gcsfs/default.nix b/pkgs/development/python-modules/gcsfs/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "2021.04.0";
> +
> +  # github sources needed for test data
> +  src = fetchFromGitHub {
> +    owner = "dask";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-qwLi4+rNSAneQbbq2ljf58jDluVo6b/2SUwUNpFb1/Y=";

You should ask them. If they did, that would be reason enough for me not to allow this package into nixpkgs.
