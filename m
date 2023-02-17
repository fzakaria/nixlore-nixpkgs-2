From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/haskell: Add clarifying sentence about versioned attributes
Date: Fri, 17 Feb 2023 18:13:21 +0000
Message-ID: <216819.rc1110170780@nixpkgs.nixlore.dev>
In-Reply-To: <216819.patch.c5b047d5a3e5@nixpkgs.nixlore.dev>
References: <216819@nixpkgs.nixlore.dev> <216819.patch.c5b047d5a3e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216819#discussion_r1110170780
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/haskell.section.md b/doc/languages-frameworks/haskell.section.md
> @@ -137,7 +137,8 @@ set the default version to a version older than the newest on Hackage. We do
>  this to get them or their reverse dependencies to compile in our package set.
>  4. For all packages, for which the newest Hackage version is not the default
>  version, there will also be a `haskellPackages.foo_x_y_z` package with the
> -newest version.
> +newest version. When the newest version changes by a new release to Hackage the
> +old attribute will disappear and be replaced by a newer one.

Maybe also add that it disappears if the default version is upgraded?
