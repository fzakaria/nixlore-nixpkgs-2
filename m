From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Sun, 15 Nov 2020 09:28:00 +0000
Message-ID: <89793.rc523732511@nixpkgs.nixlore.dev>
In-Reply-To: <89793.patch.d5b6f3cedfc8@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev> <89793.patch.d5b6f3cedfc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r523732511
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libopus/default.nix b/pkgs/development/libraries/libopus/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation {
>    configureFlags = stdenv.lib.optional fixedPoint "--enable-fixed-point"
>                  ++ stdenv.lib.optional withCustomModes "--enable-custom-modes";
>  
> -  doCheck = true;
> +  doCheck = !stdenv.isi686;

Motivation?
