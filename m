From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Generated haskell packages include incorrect dependencies
Date: Fri, 19 Aug 2022 12:05:45 +0000
Message-ID: <187430.c1220596438@nixpkgs.nixlore.dev>
In-Reply-To: <187430@nixpkgs.nixlore.dev>
References: <187430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187430#issuecomment-1220596438
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I imagine you've seen haskell.nix? Using their Cabal solver to generate a package set might be more what you're looking for?

Mmmh. I use haskell.nix for work and honestly it's a PITA (in this case mainly for evaluation time and caching as well as outdated `nixpgs`) and I don't wanna work with it for this as I just need a ghc with some packages. 

> I interpret this as saying that singletons-base needs singletons-th, but it doesn't specify anything about which version of singletons-th is necessary. It is on the user to figure out a coherent package set with versions of packages that all work together.

Well, `singletons-base` specifies in its cabal file that it needs `singletons-th`, it just doesn't put the specific version in because it doesn't mangle the name to be `singletons-th_3_1`
