From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl_0_20: do not guess -march=/-mtune=
Date: Fri, 09 Apr 2021 07:15:04 +0000
Message-ID: <118870.rc610400048@nixpkgs.nixlore.dev>
In-Reply-To: <118870.patch.13598220a699@nixpkgs.nixlore.dev>
References: <118870@nixpkgs.nixlore.dev> <118870.patch.13598220a699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118870#discussion_r610400048
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/isl/0.20.0.nix b/pkgs/development/libraries/isl/0.20.0.nix
> @@ -10,6 +10,10 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  configureFlags = [
> +    "--with-gcc-arch=generic" # don't guess -march=/mtune=
> +  ];
> +
>    enableParallelBuilding = true;
>  
>    meta = {

The package has no maintainer and maybe you want to add your self here but this is not required for this PR.
