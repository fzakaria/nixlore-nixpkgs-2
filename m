From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Tue, 24 Nov 2020 16:53:36 +0000
Message-ID: <89793.rc529728807@nixpkgs.nixlore.dev>
In-Reply-To: <89793.rc523732511@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev> <89793.rc523732511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r529728807
X-GitHub-Login: luc65r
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

I have no idea...
