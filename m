From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2_image: 2.0.5 -> 2.6.3
Date: Wed, 08 Feb 2023 13:37:26 +0000
Message-ID: <215200.rc1100152848@nixpkgs.nixlore.dev>
In-Reply-To: <215200.rc1100142384@nixpkgs.nixlore.dev>
References: <215200@nixpkgs.nixlore.dev> <215200.rc1100142384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215200#discussion_r1100152848
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame/default.nix b/pkgs/development/python-modules/pygame/default.nix
> @@ -1,5 +1,5 @@
>  { stdenv, lib, substituteAll, fetchFromGitHub, buildPythonPackage, python, pkg-config, libX11
> -, SDL2, SDL2_image, SDL2_mixer, SDL2_ttf, libpng, libjpeg, portmidi, freetype, fontconfig
> +, SDL2, SDL2_image_2_0_5, SDL2_mixer, SDL2_ttf, libpng, libjpeg, portmidi, freetype, fontconfig

Thanks. Fixed.
