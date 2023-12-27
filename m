From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lesspipe: validate and add script dependencies
Date: Wed, 27 Dec 2023 03:05:44 +0000
Message-ID: <254409.rc1436712259@nixpkgs.nixlore.dev>
In-Reply-To: <254409.rc1436633920@nixpkgs.nixlore.dev>
References: <254409@nixpkgs.nixlore.dev> <254409.rc1436633920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254409#discussion_r1436712259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lesspipe/default.nix b/pkgs/tools/misc/lesspipe/default.nix
> @@ -28,9 +47,62 @@ stdenv.mkDerivation rec {
> [...]
> +        gnugrep
> +        gnused
> +        gnutar
> +        iconv
> +        procps
> +        ncurses
> +        locale
> +      ];

For non Darwin it is probably part of glibc.

Yes I have it enabled but as seen before, it only fails on Darwin without it.
