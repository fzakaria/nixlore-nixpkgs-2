From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add cabal-paths patch for ghc 9.2.x
Date: Wed, 18 Jan 2023 18:05:36 +0000
Message-ID: <184041.c1387493951@nixpkgs.nixlore.dev>
In-Reply-To: <184041@nixpkgs.nixlore.dev>
References: <184041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184041#issuecomment-1387493951
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `enableSeperateBinOutput` does not solve the issue, for example for https://github.com/cachix/pre-commit-hooks.nix that would mean users have to downloads a few GB instead of a small closure for formatters that come from Haskell (which is quite a few).

Build failures are fixed – closure size is another matter. Since we decided with 9.0 that we are going to have this patch now (for better or worse), I'm not saying we'll never merge this. Tinkering with `mkDerivation` will improve the situation until this PR can be merged.
