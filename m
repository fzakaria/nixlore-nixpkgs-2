From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: begin bringing back haskell documentation to the nixpkgs manual
Date: Mon, 25 Jul 2022 13:53:18 +0000
Message-ID: <126674.rc928912005@nixpkgs.nixlore.dev>
In-Reply-To: <126674.rc923870867@nixpkgs.nixlore.dev>
References: <126674@nixpkgs.nixlore.dev> <126674.rc923870867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126674#discussion_r928912005
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -1,7 +1,877 @@
> [...]
> +version. For all other packages we use the latest version from Hackage.
> +Sometimes alternative versions of packages are provided whose attribute names
> +are their normal name with their version appended after an underscore, e.g.
> +`Cabal_3_4_0_0`. If you are interested in details how the package set is
> +populated, read the section [Package set
> +generation](#sec-haskell-package-set-generation).
> +
> +Most of the packages contained in `haskellPackages` don't actually build and are

Right!
