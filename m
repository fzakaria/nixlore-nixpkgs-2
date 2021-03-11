From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Thu, 11 Mar 2021 22:09:40 +0000
Message-ID: <115339.rc592757535@nixpkgs.nixlore.dev>
In-Reply-To: <115339.rc592695412@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.rc592695412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r592757535
X-GitHub-Login: meithecatte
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

I don't think that's right, that would mean that the `compiler` target gets invoked during the install phase too.
