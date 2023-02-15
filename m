From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc884.ghc-lib: downgrade to match ghc-lib-parser
Date: Wed, 15 Feb 2023 22:22:17 +0000
Message-ID: <216475.c1432136954@nixpkgs.nixlore.dev>
In-Reply-To: <216475@nixpkgs.nixlore.dev>
References: <216475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216475#issuecomment-1432136954
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `doDistribute` have any effect in the non-default package set?

Yes, if hydra jobs are created manually (which is the case for ghc-lib), then it matters.



> Did that have any negative effect?

ghc-lib doesn't compile at the moment due to a mismatch with ghc-lib-parser.
