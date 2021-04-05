From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Mon, 05 Apr 2021 19:27:12 +0000
Message-ID: <115339.rc607282000@nixpkgs.nixlore.dev>
In-Reply-To: <115339.rc592695412@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.rc592695412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r607282000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/polyml/default.nix b/pkgs/development/compilers/polyml/default.nix
> @@ -18,6 +18,10 @@ stdenv.mkDerivation rec {
>      "--with-gmp"
>    ];
>  
> +  buildPhase = ''
> +    make compiler

Why? Using ``makeFlags = [ "compiler" ];`` should do the same.
