From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Haskell shell completion
Date: Fri, 11 Dec 2020 08:17:25 +0000
Message-ID: <106591.c743046157@nixpkgs.nixlore.dev>
In-Reply-To: <106591@nixpkgs.nixlore.dev>
References: <106591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106591#issuecomment-743046157
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you rebase this on the `haskell-updates` branch?

Done.

> Also, is this related at all to [NixOS/cabal2nix#474](https://github.com/NixOS/cabal2nix/pull/474) by @zimbatm?

It has the same goal, but those packages don't use `optparse-applicative`, so the implementation is different.
I'm surprised to see these overrides implemented in `cabal2nix`. Doesn't that make it harder to contribute to it?
