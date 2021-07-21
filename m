From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] haskellPackages: update stackage and hackage
Date: Wed, 21 Jul 2021 07:07:13 +0000
Message-ID: <130424.c883946794@nixpkgs.nixlore.dev>
In-Reply-To: <130424@nixpkgs.nixlore.dev>
References: <130424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130424#issuecomment-883946794
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nh2 @sternenseemann With the recent merge of `master` into `haskell-updates`, it looks like the `muslGHCs` are now broken because of some problem compiling Python3:

- https://github.com/cdepillabout/nix-haskell-updates-status/tree/b0da4721587e900154c81b0be3727af45415ea16
- https://hydra.nixos.org/build/148235665#tabs-summary
