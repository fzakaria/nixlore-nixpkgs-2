From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CP2K: init at 8.2.0
Date: Fri, 09 Jul 2021 08:36:50 +0000
Message-ID: <129662.rc666776333@nixpkgs.nixlore.dev>
In-Reply-To: <129662.rc666286173@nixpkgs.nixlore.dev>
References: <129662@nixpkgs.nixlore.dev> <129662.rc666286173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129662#discussion_r666776333
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fftw/default.nix b/pkgs/development/libraries/fftw/default.nix
> @@ -25,6 +25,8 @@ stdenv.mkDerivation {
>      ++ optional withDoc "info"; # it's dev-doc only
>    outputBin = "dev"; # fftw-wisdom
>  
> +  nativeBuildInputs = [ gfortran ];

@SuperSandro2000 I was referring to `fftw`. I think we should have separate attribute for `fftw` with Fortran enabled. CP2K of course needs to build with fortran.
