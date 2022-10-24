From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between pandoc-crossref and haskell-language-server (libHShaddock)
Date: Mon, 24 Oct 2022 22:29:04 +0000
Message-ID: <197389.c1289712713@nixpkgs.nixlore.dev>
In-Reply-To: <197389@nixpkgs.nixlore.dev>
References: <197389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197389#issuecomment-1289712713
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If Et7f3 is right, then there should be different haddock derivations in the closures of haskellPackages.haskell-language-server and haskellPackages.crossref-pandoc. I think that’s theoretically possible, but quite unlikely because haddock is a boot package delivered with ghc and I have never heard of a situation, where we build different packages in the same package set with different ghcs.
