From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] haskellPackages: update stackage and hackage
Date: Sun, 20 Jun 2021 22:33:20 +0000
Message-ID: <127438.c864620476@nixpkgs.nixlore.dev>
In-Reply-To: <127438@nixpkgs.nixlore.dev>
References: <127438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127438#issuecomment-864620476
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* hakyll seems a matter of adding <https://github.com/jaspervdj/hakyll/commit/e0c63558a82ac4347181d5d77dce7f763a1db410> as a patch
* termonad is a matter of adding it to the `aarch64` doctest disable list in `configuration-arm.nix`
* cachix is pending an upstream fix <https://github.com/cachix/cachix/issues/381> (we probably should add domen as a maintainer here)
