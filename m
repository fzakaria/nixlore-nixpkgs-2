From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Mon, 08 Mar 2021 20:13:31 +0000
Message-ID: <115339.rc589717119@nixpkgs.nixlore.dev>
In-Reply-To: <115339.rc589053338@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.rc589053338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r589717119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/polyml/default.nix b/pkgs/development/compilers/polyml/default.nix
> @@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
>      "--with-gmp"
>    ];
>  
> +  buildPhase = ''
> +    make compiler
> +    make compiler

Yes please. I don't usually check extended commit messages.
