From: "jbuchermn" <jbuchermn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Purescript marked as unsupported on aarch64-darwin
Date: Fri, 29 Jul 2022 13:52:57 +0000
Message-ID: <183481.c1199313065@nixpkgs.nixlore.dev>
In-Reply-To: <183481@nixpkgs.nixlore.dev>
References: <183481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183481#issuecomment-1199313065
X-GitHub-Login: jbuchermn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I tried using `haskell.packages.ghc923.purescript` but at least on the first try it didn't work. I'll keep on trying and use my working derivation meanwhile. At least it's clear, there's no need for an additional source-built purescript derivation in nixpkgs.
> 
> `haskell.packages.ghc923.purescript` is not expected to work. At the moment only `haskell.packages.ghc902.purescript == haskellPackages.purescript` is known to work.

Didn't expect that. Thanks a lot, that works.
