From: "iteratee" <iteratee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc94*: backport Cabal bugfix for Paths_ modules
Date: Fri, 24 Feb 2023 00:11:58 +0000
Message-ID: <217875.c1442604544@nixpkgs.nixlore.dev>
In-Reply-To: <217875@nixpkgs.nixlore.dev>
References: <217875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217875#issuecomment-1442604544
X-GitHub-Login: iteratee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is `--enable-relocatable` useful with nix?

I don't think it's used by anyone in nix, or it would have been fixed by now. It's used by bazel, which can borrow compilers and libraries from nix.

That said, it's clearly a bug. The fix is in upstream so nix will get it eventually. I don't believe the fix causes any problems when `--enable-relocatable` isn't passed.
