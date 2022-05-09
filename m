From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jemalloc: 5.2.1 -> 5.3.0
Date: Mon, 09 May 2022 13:56:18 +0000
Message-ID: <171859.rc868043963@nixpkgs.nixlore.dev>
In-Reply-To: <171859.patch.e9218500bad5@nixpkgs.nixlore.dev>
References: <171859@nixpkgs.nixlore.dev> <171859.patch.e9218500bad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171859#discussion_r868043963
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/jemalloc/default.nix b/pkgs/development/libraries/jemalloc/default.nix
> @@ -13,21 +13,13 @@
> [...]
>      url = "https://github.com/jemalloc/jemalloc/releases/download/${version}/${pname}-${version}.tar.bz2";
> -    sha256 = "1xl7z0vwbn5iycg7amka9jd6hxd8nmfk7nahi4p9w2bnw9f0wcrl";
> +    sha256 = "sha256-LbgtHnEZ3z5xt2QCGbbf6EeJvAU3mDw7esT3GJrs/qo=";
>    };
>  
> -  patches = [
> -    # workaround https://github.com/jemalloc/jemalloc/issues/2091
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
