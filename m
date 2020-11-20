From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell builds do not always build/source test dependencies
Date: Fri, 20 Nov 2020 04:56:03 +0000
Message-ID: <104349.c730850212@nixpkgs.nixlore.dev>
In-Reply-To: <104349@nixpkgs.nixlore.dev>
References: <104349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104349#issuecomment-730850212
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried an earlier nixpkgs commit (c565d7cc16f5409304b5f3815115d373e3632811, which was some arbitrary 20.03 release from February) along with GHC 8.6.5 (since that's what was in-tree at the time).

`ghc-pkg list` looks like it still doesn't display the transitive test dependencies and `cabal test` still tries to download from Hackage, so maybe I'm just misunderstanding how this is all meant to work together.
