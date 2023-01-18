From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-docs: nits
Date: Wed, 18 Jan 2023 01:10:01 +0000
Message-ID: <211239.rc1072987533@nixpkgs.nixlore.dev>
In-Reply-To: <211239.patch.eda69033eb32@nixpkgs.nixlore.dev>
References: <211239@nixpkgs.nixlore.dev> <211239.patch.eda69033eb32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211239#discussion_r1072987533
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -39,22 +39,22 @@ haskellPackages.abacate                                                     abac
> [...]
> +Also, the `haskellPackages` set is included on [search.nixos.org].
>  
>  The attribute names in `haskellPackages` always correspond with their name on
> -Hackage. Since Hackage allows names that are not valid Nix without extra
> -escaping, you sometimes need to extra care when handling attribute names like
> -`3dmodels`.
> +Hackage. Since Hackage allows names that are not valid Nix without escaping,
> +you sometimes need to take care when handling attribute names like `3dmodels`.

```suggestion
you need to take care when handling attribute names like `3dmodels`.
```
