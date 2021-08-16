From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] haskellPackages: ghc 8.10.4 -> 8.10.6
Date: Mon, 16 Aug 2021 18:22:13 +0000
Message-ID: <134317.c899722289@nixpkgs.nixlore.dev>
In-Reply-To: <134317@nixpkgs.nixlore.dev>
References: <134317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134317#issuecomment-899722289
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will support aarch64-darwin?

For cross-compilation yes (from `x86_64-darwin`, at least in theory), natively *no*. We don't have a `ghc8106Binary` derivation at the moment, so we can't bootstrap GHC 8.10.6 on aarch64-darwin natively.

None of the Haskell maintainers has any aarch64-darwin hardware for testing purposes, so if you want it, please contribute it (or, I guess, mail us an M1 macbook).
