From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] indilib: set platform to linux
Date: Tue, 06 Apr 2021 23:44:07 +0000
Message-ID: <118696.rc608247502@nixpkgs.nixlore.dev>
In-Reply-To: <118696.patch.a7f0c19d486f@nixpkgs.nixlore.dev>
References: <118696@nixpkgs.nixlore.dev> <118696.patch.a7f0c19d486f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118696#discussion_r608247502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
> @@ -24,20 +24,11 @@ stdenv.mkDerivation rec {
> [...]
> -    zlib
> -    boost
> -    libnova
> -    libjpeg
> -    gsl
> -    fftw
> +    curl boost zlib libusb1 gsl fftw
> +    libnova cfitsio libjpeg

```suggestion
    curl
    cfitsio
    libusb1
    zlib
    boost
    libnova
    libjpeg
    gsl
    fftw
```
