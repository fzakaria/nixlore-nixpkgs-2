From: "sloane-shark" <sloane-shark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cabal-paths patch for ghc 9.2.x
Date: Wed, 04 Jan 2023 02:10:04 +0000
Message-ID: <184041.c1370410704@nixpkgs.nixlore.dev>
In-Reply-To: <184041@nixpkgs.nixlore.dev>
References: <184041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184041#issuecomment-1370410704
X-GitHub-Login: sloane-shark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the patch that got added to all builds for 9.2.x (https://github.com/haskell/cabal/commit/6c796218c92f93c95e94d5ec2d077f6956f68e98.patch) updates some of the same files as this patch, so I have to hardcode it to address those changes. I would say this should be fine, except for [the note](https://github.com/matthewess/nixpkgs/blob/a3e83c492690dfc0d9aa52352d3055eb75345a8a/pkgs/development/compilers/ghc/9.2.4.nix?rgh-link-date=2023-01-04T02%3A10%3A04Z#L199) that says
> Can be removed if the Cabal library included with ghc backports the linked fix

But I guess that could just be addressed with a revert of the appropriate commit?
