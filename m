From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] reason: ppxlib migration
Date: Mon, 07 Jun 2021 14:23:32 +0000
Message-ID: <126066.rc646636199@nixpkgs.nixlore.dev>
In-Reply-To: <126066.rc646612503@nixpkgs.nixlore.dev>
References: <126066@nixpkgs.nixlore.dev> <126066.rc646612503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126066#discussion_r646636199
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/reason/default.nix b/pkgs/development/compilers/reason/default.nix
> @@ -13,11 +13,27 @@ stdenv.mkDerivation rec {
> [...]
> +    menhir
> +  ];
> +
> +  propagatedBuildInputs = [
> +    menhirLib
> +    merlin-extend
> +    ppxlib
> +  ];

Forgive my ignorance. I was replacing ocaml-migrate-parsetree which was propagated. I incorrectly thought this should be too. I'll fix it.
