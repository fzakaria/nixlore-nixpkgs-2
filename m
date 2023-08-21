From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: default GHC 9.2 -> 9.4, Stackage 21 and hackage update
Date: Mon, 21 Aug 2023 16:00:07 +0000
Message-ID: <240387.c1686601267@nixpkgs.nixlore.dev>
In-Reply-To: <240387@nixpkgs.nixlore.dev>
References: <240387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240387#issuecomment-1686601267
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 The test suite of spdx doesn't pass with base >= 4.17, it seems, so we'll have to ask that upstream for a fix.

Edit: https://github.com/phadej/spdx/issues/33
Edit2: https://hydra.nixos.org/build/232664708
