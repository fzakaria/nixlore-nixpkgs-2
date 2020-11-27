From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] #104970: Update and rename perl.xml to perl.md
Date: Fri, 27 Nov 2020 23:02:10 +0000
Message-ID: <105175.rc531803655@nixpkgs.nixlore.dev>
In-Reply-To: <105175.r540207694@nixpkgs.nixlore.dev>
References: <105175@nixpkgs.nixlore.dev> <105175.r540207694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105175#discussion_r531803655
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/perl.md b/doc/languages-frameworks/perl.md
> @@ -0,0 +1,181 @@
> [...]
> +```
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i perl -p perl perlPackages.DBFile
> +```
> +
> +## Packaging Perl programs
> +
> +   Nixpkgs provides a function *buildPerlPackage*, a generic package builder function for any Perl package that has a standard *Makefile.PL*. It’s implemented in

```suggestion
   Nixpkgs provides a function `buildPerlPackage`, a generic package builder function for any Perl package that has a standard `Makefile.PL`. It’s implemented in 
```
I think it's more idiomatic in Markdown to use literals instead of emphasis for this kind of thing.
