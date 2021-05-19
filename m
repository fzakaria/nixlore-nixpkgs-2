From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.packages: deal with evaluation fall out of most recent stackage update
Date: Wed, 19 May 2021 15:52:52 +0000
Message-ID: <123683.c844236710@nixpkgs.nixlore.dev>
In-Reply-To: <123683@nixpkgs.nixlore.dev>
References: <123683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123683#issuecomment-844236710
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I feel like I had encountered these issues before. Can you tell how the loop got introduced?
> 
> As outlined in the commit message:
> 
> random 1.2.0 tests -> doctest -> syb tests -> tasty -> optparse-applicative tests -> QuickCheck -> random 1.2.0
> 
> We actually had that in `cabal-install` where we already used random 1.2.0 (see [5110223](https://github.com/NixOS/nixpkgs/commit/5110223f4ae72b15d2a4ffa14ea1f1594b8a2351)) and we used the `dontCheck` approach as well there.

What I meant is: Is this a new problem or did older random versions also have this loop and how did we solve this then? But it’s not that important …
