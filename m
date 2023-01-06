From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] haskellPackages: update stackage and hackage
Date: Fri, 06 Jan 2023 23:04:04 +0000
Message-ID: <209112.c1374237534@nixpkgs.nixlore.dev>
In-Reply-To: <209112@nixpkgs.nixlore.dev>
References: <209112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209112#issuecomment-1374237534
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, the error message I get, when I try to build nix-diff with a jailbreak is something I have never seen from ghc.

```
 src/Nix/Diff/Types.hs:103:12: error:
     • solveWanteds: too many iterations (limit = 4)
         Unsolved: WC {}
         Set limit with -fconstraint-solver-iterations=n; n=0 for no limit
     • When deriving the instance for (Arbitrary DerivationDiff)
     |
 103 |   deriving Arbitrary via GenericArbitrary DerivationDiff
     |            ^^^^^^^^^
