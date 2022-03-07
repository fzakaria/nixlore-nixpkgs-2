From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [python-updates] python3Packages.tensorflow: 2.7.1 -> 2.8.0
Date: Mon, 07 Mar 2022 17:00:53 +0000
Message-ID: <163151.rc820910112@nixpkgs.nixlore.dev>
In-Reply-To: <163151.rc820723627@nixpkgs.nixlore.dev>
References: <163151@nixpkgs.nixlore.dev> <163151.rc820723627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163151#discussion_r820910112
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -361,12 +356,12 @@ let
> [...]
>        # cudaSupport causes fetch of ncclArchive, resulting in different hashes
>        sha256 = if cudaSupport then
> -        "sha256-+szc2mRoImwijzbj3nw6HmZp3DeRjjPRU5yC+5AEbkg="
> +        "sha256-dQEyfueuQPcGvbhuh8Al45np3nRLDw2PCfC2lEqAH50="
>        else
>          if stdenv.isDarwin then
> -          "sha256-+bwIzp6t7gRJPcI8B5oyuf9z0AjCAyggUR7x+vv5kFs="
> +          "0000000000000000000000000000000000000000000000000000000000000000"

@NixOS/darwin-maintainers Can one of you try the darwin build and get me the hash please?
