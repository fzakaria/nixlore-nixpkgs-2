From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] haskellPackages: update stackage and hackage
Date: Sat, 07 Aug 2021 10:51:01 +0000
Message-ID: <132647.c894638551@nixpkgs.nixlore.dev>
In-Reply-To: <132647@nixpkgs.nixlore.dev>
References: <132647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132647#issuecomment-894638551
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A note on related PRs:

* <https://github.com/NixOS/nixpkgs/pull/132994> is towards getting `sbv` to compile on aarch64 because I'm getting quite annoyed by using `unsupported-platforms` on all its transitive dependencies; Will need to solve <https://github.com/GaloisInc/libBF-hs/issues/15> as well though
* <https://github.com/NixOS/nixpkgs/pull/133001> should fix quite a few failures on darwin for us
* <https://github.com/NixOS/nixpkgs/pull/131951> as always `muslGHCs` working is blocked on this (or someone properly investigating why it doesn't work)
