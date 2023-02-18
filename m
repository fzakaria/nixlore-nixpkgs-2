From: "sloane-shark" <sloane-shark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add cabal-paths patch for ghc 9.2.x
Date: Sat, 18 Feb 2023 01:01:48 +0000
Message-ID: <216857.c1435433550@nixpkgs.nixlore.dev>
In-Reply-To: <216857@nixpkgs.nixlore.dev>
References: <216857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216857#issuecomment-1435433550
X-GitHub-Login: sloane-shark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that `haskell.compilers.{ghc924,ghc925}` both build.

`jacinda` still fails, by way of `regex-rure`.

I've tried `nix run .#haskell.packages.{ghc924,ghc925}.{ormolu,ghcid.bin}`, and while both failed, it was for two different reasons, neither related to the error that occurs without the patch.
