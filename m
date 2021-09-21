From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Tue, 21 Sep 2021 20:50:42 +0000
Message-ID: <138407.c924373422@nixpkgs.nixlore.dev>
In-Reply-To: <138407@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#issuecomment-924373422
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> haskellPackages is already the biggest part of the repo size and this PR won't help with that. IIRC almost all of the biggest files in the pack are from haskellPackages with a few nodePackages in between.

I  would like to trade the necessary huge config file in for a sensible backporting workflow for `haskellPackages`. I'm currently not aware of a better way to do it, sadly.

I agree though that especially the `hackage-packages.nix` problem will be solved somehow, it not only impacts repository size, but also evaluation performance. See <https://github.com/NixOS/cabal2nix/issues/518>.
