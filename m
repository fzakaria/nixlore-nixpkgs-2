From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibcLocales: support building on musl
Date: Sun, 17 Oct 2021 23:19:49 +0000
Message-ID: <141971.rc730493725@nixpkgs.nixlore.dev>
In-Reply-To: <141971.patch.94a3ae033822@nixpkgs.nixlore.dev>
References: <141971@nixpkgs.nixlore.dev> <141971.patch.94a3ae033822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141971#discussion_r730493725
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/locales.nix b/pkgs/development/libraries/glibc/locales.nix
> @@ -6,7 +6,7 @@
>     https://sourceware.org/git/?p=glibc.git;a=blob;f=localedata/SUPPORTED
>  */
>  
> -{ lib, stdenv, buildPackages, callPackage, writeText
> +{ lib, stdenv, buildPackages, callPackage, writeText, glibc, bison, python3Minimal

Two of the arguments added are now unused.
