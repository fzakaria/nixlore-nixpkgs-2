From: "sableseyler" <sableseyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 1.0.0pre1175_ef6a75f -> 1.0.0-beta3
Date: Sun, 06 Jun 2021 00:31:40 +0000
Message-ID: <122665.rc646053206@nixpkgs.nixlore.dev>
In-Reply-To: <122665.rc637334330@nixpkgs.nixlore.dev>
References: <122665@nixpkgs.nixlore.dev> <122665.rc637334330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122665#discussion_r646053206
X-GitHub-Login: sableseyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -1,61 +1,70 @@
> [...]
> +    ./disable-luajit-file-download.patch
> +  ];
>    postPatch = ''
> -    substituteInPlace Makefile \
> -      --replace '-lcurses' '-lncurses'
> -
>      substituteInPlace src/terralib.lua \
>        --subst-var-by NIX_LIBC_INCLUDE ${lib.getDev stdenv.cc.libc}/include

Okay. Shiny. I'll set that up shortly. You want to be included in the maintainer list?
