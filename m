From: "StefanSchroeder" <StefanSchroeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] #104970: Update and rename perl.xml to perl.md
Date: Sat, 05 Dec 2020 15:17:36 +0000
Message-ID: <105175.rc536807040@nixpkgs.nixlore.dev>
In-Reply-To: <105175.rc536407992@nixpkgs.nixlore.dev>
References: <105175@nixpkgs.nixlore.dev> <105175.rc536407992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105175#discussion_r536807040
X-GitHub-Login: StefanSchroeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/perl.section.md b/doc/languages-frameworks/perl.section.md
> @@ -0,0 +1,179 @@
> [...]
> +```ShellSession
> +#!/usr/bin/env nix-shell
> +#! nix-shell -i perl -p perl perlPackages.DBFile
> +```
> +
> +## Packaging Perl programs {#ssec-perl-packaging}
> +
> +Nixpkgs provides a function `buildPerlPackage`, a generic package builder function for any Perl package that has a standard `Makefile.PL`. It’s implemented in

@jtolnar I am unable to squash my commits. Trying to follow the instructions here https://medium.com/@mittalyashu/how-to-squash-commits-in-a-github-pull-request-97b36576eacb leads to a tremendous amount of merge conflicts by commits that I didn't make... Please advise.
"Auto-merging pkgs/top-level/all-packages.nix
CONFLICT (content): Merge conflict in pkgs/top-level/all-packages.nix
error: could not apply a64d7d84456... Revert "Revert "texinfo: revert to version 6.5 on Darwin""
"
