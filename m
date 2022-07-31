From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cabal-paths patch for ghc 9.2.x
Date: Sun, 31 Jul 2022 10:04:07 +0000
Message-ID: <184041.c1200391949@nixpkgs.nixlore.dev>
In-Reply-To: <184041@nixpkgs.nixlore.dev>
References: <184041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184041#issuecomment-1200391949
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nixpkgs-review pr 184041` failed on the `jacinda` package, but i tested on master and it fails for the same reason. seems like this should be marked as broken on (at least) aarch64-darwin. would it be worth including that in this PR, or not since it's unrelated?

Feel free to add a conditional `markBroken` for `regex-rure` (which is actually failing) in this PR. Be sure to link the actual issue in a comment as well: https://github.com/haskell/c2hs/issues/33#issuecomment-31282517
