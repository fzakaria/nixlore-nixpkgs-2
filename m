From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unbreak bson and mongoDB
Date: Mon, 10 May 2021 10:28:16 +0000
Message-ID: <122428.c836525804@nixpkgs.nixlore.dev>
In-Reply-To: <122428@nixpkgs.nixlore.dev>
References: <122428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122428#issuecomment-836525804
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/cabal2nix/blob/e18310f2eae5d2d7b73512b0b75396224fbf76ca/src/Distribution/Nixpkgs/Haskell/FromCabal/PostProcess.hs#L83 Does it need to be added in here?
I don't see anything flag-related in this dir: https://github.com/NixOS/nixpkgs/tree/0b973eaa9441f894c65e5008a042b21025f6ff44/pkgs/development/haskell-modules/configuration-hackage2nix
