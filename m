From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Haskell shell completion
Date: Sat, 12 Dec 2020 13:03:38 +0000
Message-ID: <106591.c743753078@nixpkgs.nixlore.dev>
In-Reply-To: <106591@nixpkgs.nixlore.dev>
References: <106591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106591#issuecomment-743753078
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

> I'm surprised to see these overrides implemented in cabal2nix. Doesn't that make it harder to contribute to it?

I'm not sure of the full backstory, but I think the idea is that if you put overrides directly into `cabal2nix`, they will work for anyone running `cabal2nix` (even if they are not using the package set from nixpkgs).

This used to be important when there were tools like `stack2nix` that directly made use of `cabal2nix`, but maybe not as important anymore?
