From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-docs: Various small improvements
Date: Sun, 15 Jan 2023 18:24:16 +0000
Message-ID: <210922.rc1070660781@nixpkgs.nixlore.dev>
In-Reply-To: <210922.patch.26ef8978d859@nixpkgs.nixlore.dev>
References: <210922@nixpkgs.nixlore.dev> <210922.patch.26ef8978d859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210922#discussion_r1070660781
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -134,14 +119,98 @@ haskell.packages.ghc924.abc-puzzle
> [...]
> +5. For some packages, we also manually add other `haskellPackages.foo_x_y_z`
> +versions, if they are required for a certain build.
> +
> +Relying on `haskellPackages.foo_x_y_z` attributes in derivations outside
> +nixpkgs is discouraged because they may change or disappear with every package
> +set update.
> +
> +All `haskell.packages.*` package sets use the same derivations and the same sets

```suggestion
All `haskell.packages.*` package sets use the same package descriptions and the same sets
```
