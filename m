From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc94.gi-gtk: unbreak dependencies and package
Date: Mon, 19 Dec 2022 22:57:06 +0000
Message-ID: <205814.c1358522170@nixpkgs.nixlore.dev>
In-Reply-To: <205814@nixpkgs.nixlore.dev>
References: <205814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205814#issuecomment-1358522170
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> gi-graphene builds if in configuration we add graphene as a build dependency

It is possible that no one has added a `graphene` dependency for `gi-graphene` yet, which may require being sent as a PR here:

https://github.com/NixOS/cabal2nix/blob/021a48f4b4942462154b06fd81429a248638f87f/cabal2nix/src/Distribution/Nixpkgs/Haskell/FromCabal/Name.hs#L16-L27
