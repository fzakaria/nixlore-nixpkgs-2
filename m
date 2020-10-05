From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell-language-server: Init wrapper for multiple ghc versions at 0.5.0
Date: Mon, 05 Oct 2020 02:55:35 +0000
Message-ID: <99519.r501697393@nixpkgs.nixlore.dev>
In-Reply-To: <99519@nixpkgs.nixlore.dev>
References: <99519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99519#pullrequestreview-501697393
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't use haskell-language-server, but this looks pretty good to me.

If I could make one suggestion, it would be to have some documentation in `development/tools/haskell/haskell-language-server/withWrapper.nix` that gave a short explanation of how this is supposed to be used.

For instance, if I was new to nixpkgs, my first thoughts would be:

- How do I use haskell-language-server from nixpkgs?
- Is it sufficient to do `nix-shell -p cabal -p ghc -p haskell-language-server` and just start using it?  Or is there some other sort of setup I need?
- It appears that haskell-language-server installs different versions, so will it basically just automatically work with different ghc versions?  Or do I have to do something so this works?  If I want haskell-language-server for a different ghc version, do I have to override the `haskellPackages` argument to `development/tools/haskell/haskell-language-server/withWrapper.nix`?

I guess it would be nice to have this in the official documentation as well, but personally I'd be fine with just documenting it here in the code.

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
