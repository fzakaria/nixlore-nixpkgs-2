From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sage: 9.4 -> 9.5
Date: Wed, 19 Jan 2022 15:35:10 +0000
Message-ID: <140889.rc787873942@nixpkgs.nixlore.dev>
In-Reply-To: <140889.patch.56b3968becfb@nixpkgs.nixlore.dev>
References: <140889@nixpkgs.nixlore.dev> <140889.patch.56b3968becfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140889#discussion_r787873942
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/lcalc/default.nix b/pkgs/development/libraries/science/math/lcalc/default.nix
> @@ -1,94 +1,37 @@
> [...]
>    pname = "lcalc";
>  
>    src = fetchurl {
> -    # original at http://oto.math.uwaterloo.ca/~mrubinst/L_function_public/CODE/L-${version}.tar.gz, no longer available
> -    # "newer" version at google code https://code.google.com/archive/p/l-calc/source/default/source
> -    url = "mirror://sageupstream/lcalc/lcalc-${version}.tar.bz2";
> -    sha256 = "1c6dsdshgxhqppjxvxhp8yhpxaqvnz3d1mlh26r571gkq8z2bm43";
> +    url = "https://gitlab.com/sagemath/lcalc/-/archive/${version}/lcalc-${version}.tar.bz2";

This should use fetchFromGitLab.
