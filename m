From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc865.base-noprelude is broken (breaks pandoc on ghc865)
Date: Thu, 19 Nov 2020 03:27:11 +0000
Message-ID: <95970.c730105142@nixpkgs.nixlore.dev>
In-Reply-To: <95970@nixpkgs.nixlore.dev>
References: <95970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95970#issuecomment-730105142
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `haskell-updates` branch has now been updated to Stackage Nightly, which is currently using ghc-8.10.2.

Given that it hasn't been fixed, I don't think it is likely that anyone will look into getting pandoc building on the old ghc-8.6.5.  If you need pandoc building with an old GHC, I suggest you just use an old version of nixpkgs.
