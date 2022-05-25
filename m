From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ber_metaocaml: n107 -> n111
Date: Wed, 25 May 2022 21:57:07 +0000
Message-ID: <173816.rc882147348@nixpkgs.nixlore.dev>
In-Reply-To: <173816.rc881335266@nixpkgs.nixlore.dev>
References: <173816@nixpkgs.nixlore.dev> <173816.rc881335266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173816#discussion_r882147348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ocaml/ber-metaocaml.nix b/pkgs/development/compilers/ocaml/ber-metaocaml.nix
> @@ -34,9 +34,7 @@ stdenv.mkDerivation rec {
>  
>    prefixKey = "-prefix ";
>    configureFlags = optionals useX11
> -    [ "-x11lib" x11lib
> -      "-x11include" x11inc
> -      "-flambda"
> +    [ "--enable-flambda"

The formatting is now also weird. This could easily be in one line.
