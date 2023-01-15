From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-docs: Various small improvements
Date: Sun, 15 Jan 2023 18:23:05 +0000
Message-ID: <210922.rc1070660484@nixpkgs.nixlore.dev>
In-Reply-To: <210922.patch.26ef8978d859@nixpkgs.nixlore.dev>
References: <210922@nixpkgs.nixlore.dev> <210922.patch.26ef8978d859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210922#discussion_r1070660484
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -134,14 +119,98 @@ haskell.packages.ghc924.abc-puzzle
> [...]
> +1. By default, for every package `haskellPackages.foo` is the newest version
> +found on Hackage (at the time of the last update of our package set).
> +2. If the Stackage snapshot that we use (usually the newest LTS snapshot)
> +contains a package, we use the Stackage version as default version for that
> +package.
> +3. For some packages, which are not on Stackage, we have manual overrides to
> +set the default version to a version older than the newest on Hackage. We do
> +this to get them or their dependencies to compile in our package set.

```suggestion
this to get them or their reverse dependencies to compile in our package set.
```
