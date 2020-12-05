From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] #104970: Update and rename perl.xml to perl.md
Date: Sat, 05 Dec 2020 15:29:08 +0000
Message-ID: <105175.rc536808878@nixpkgs.nixlore.dev>
In-Reply-To: <105175.rc536407992@nixpkgs.nixlore.dev>
References: <105175@nixpkgs.nixlore.dev> <105175.rc536407992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105175#discussion_r536808878
X-GitHub-Login: jtojnar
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

For squashing, I would suggest rebasing onto the parent commit of your first commit instead of `master`. That way you will have less commits to worry about.

```
git rebase -i c7a82285f6c63816b66e78fa1b66fb2bfbe67f8f^
```

But note that you will need to rebase onto `master` anyway, to resolve the conflict in `index.xml`.
