From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scheme-bytestructures: add tests and make flags
Date: Sat, 10 Sep 2022 03:58:58 +0000
Message-ID: <189428.rc967578705@nixpkgs.nixlore.dev>
In-Reply-To: <189428.rc962313801@nixpkgs.nixlore.dev>
References: <189428@nixpkgs.nixlore.dev> <189428.rc962313801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189428#discussion_r967578705
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/scheme-modules/scheme-bytestructures/default.nix b/pkgs/development/scheme-modules/scheme-bytestructures/default.nix
> @@ -17,18 +17,16 @@ stdenv.mkDerivation rec {
> [...]
>      autoreconfHook pkg-config
>    ];
>    buildInputs = [
>      guile
>    ];
>  
> +  doCheck = true;
> +  makeFlags = [ "GUILE_AUTO_COMPILE=0" ];

This is addressed at a review with similar changes at #189421 ([comment link](https://github.com/NixOS/nixpkgs/pull/189421#discussion_r962424917)).
