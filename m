From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc{901,921}: use hlint_3_3_4 instead of hlint_3_3_1
Date: Sat, 11 Sep 2021 01:27:30 +0000
Message-ID: <137334.c917313528@nixpkgs.nixlore.dev>
In-Reply-To: <137334@nixpkgs.nixlore.dev>
References: <137334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137334#issuecomment-917313528
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't really test this because `base16-bytestring_0_1_1_7`, pulled in by `cabal-install`, is broken (depends on `bytestring < 0.11`, which is unavailable).

Edit: Wait, I was adding the `cabal-install` dependency myself, and even then it's only broken for GHC 9.2.1. Sorry for the confusion.  `hlint` works fine on GHC 9.0.1 with this PR.
