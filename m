From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] haskellPackages: update stackage and hackage
Date: Sat, 08 Oct 2022 17:08:40 +0000
Message-ID: <194600.c1272360234@nixpkgs.nixlore.dev>
In-Reply-To: <194600@nixpkgs.nixlore.dev>
References: <194600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194600#issuecomment-1272360234
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lf- @9999years @ttuegel 
It looks like cabal2nix is broken on aarch64 with ghc942 because `foundation` isn't building:

https://hydra.nixos.org/build/193180160

Any interest in either looking into this, or reporting upstream?

_edit_: Oh whoops, just saw @sternenseemann's comment.

@sternenseemann I guess I'll just go ahead and disable cabal2nix on ghc942 on aarch64-linux in `release-haskell.nix` for now.
