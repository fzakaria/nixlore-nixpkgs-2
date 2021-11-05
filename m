From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Haskell: haskell.lib.composable init and switch
Date: Fri, 05 Nov 2021 12:25:51 +0000
Message-ID: <142940.c961855663@nixpkgs.nixlore.dev>
In-Reply-To: <142940@nixpkgs.nixlore.dev>
References: <142940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142940#issuecomment-961855663
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * don’t deprecate the old module functions
> 
>     * call it `.compose` instead of `composable` (just less typing and same content)
> 
>     * Maybe add some documentation to the non-compose module header and the nixpkgs haskell documentation that `compose` is preferred.

done done done, https://github.com/NixOS/cabal2nix/pull/528

>     * Define everything in `compose` in terms of the old definitions, don’t duplicate any implementation as it does right now (single source of truth).

The old `lib` has always been defined in terms of `compose`, I hope this is OK.  

> Other than that I’m looking forward to using these functions in the future.

Me too!
