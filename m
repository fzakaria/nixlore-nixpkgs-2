From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Haskell] doctest 0.20.1 is no longer broken
Date: Sun, 23 Oct 2022 15:54:09 +0000
Message-ID: <197388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197388
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can see this version check in master

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix#L13

and in haskell-updates:

https://github.com/NixOS/nixpkgs/blob/haskell-updates/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix#L13

I can confirm that the newest release 0.20.1 is no longer broken: https://github.com/sol/doctest/issues/383 / https://hackage.haskell.org/package/doctest, so can these checks be removed please?

I'd have PR'd, but I'm not sure everywhere it's referenced and needs update to 0.20.1 at the same time.

Thanks

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197388
