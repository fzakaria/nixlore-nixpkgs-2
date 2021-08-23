From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-modules: fix R packages
Date: Mon, 23 Aug 2021 04:06:51 +0000
Message-ID: <128735.rc693638357@nixpkgs.nixlore.dev>
In-Reply-To: <128735.rc693005174@nixpkgs.nixlore.dev>
References: <128735@nixpkgs.nixlore.dev> <128735.rc693005174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128735#discussion_r693638357
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -338,12 +340,14 @@ let
> [...]
> +    terra = [ pkgs.gdal pkgs.proj pkgs.geos ];
>      showtext = [ pkgs.zlib pkgs.libpng pkgs.icu pkgs.freetype.dev ];
>      simplexreg = [ pkgs.gsl_1 ];
>      spate = [ pkgs.fftw.dev ];
>      ssanv = [ pkgs.proj ];
>      stsm = [ pkgs.gsl_1 ];
>      stringi = [ pkgs.icu.dev ];
> +    svglite = [ pkgs.libpng.dev ];

Latest push should resolve this.
