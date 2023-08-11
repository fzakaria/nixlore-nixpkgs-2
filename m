From: "mpilgrem" <mpilgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Changing pkgsMusl.haskell.compiler.ghc927 to .ghc945: segmentation fault with hsc2hs-created executable
Date: Fri, 11 Aug 2023 23:05:01 +0000
Message-ID: <239357.c1675501199@nixpkgs.nixlore.dev>
In-Reply-To: <239357@nixpkgs.nixlore.dev>
References: <239357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239357#issuecomment-1675501199
X-GitHub-Login: mpilgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to move from GHC 9.2.7 to GHC 9.2.8 and experienced the same problem: packages that use `hsc2hs` segfault.
