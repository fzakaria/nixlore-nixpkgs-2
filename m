From: "golddranks" <golddranks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc doesn't build on Raspberry Pi 4
Date: Tue, 25 Aug 2020 01:08:57 +0000
Message-ID: <96154.c679443615@nixpkgs.nixlore.dev>
In-Reply-To: <96154@nixpkgs.nixlore.dev>
References: <96154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96154#issuecomment-679443615
X-GitHub-Login: golddranks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that building with GHC 8.10.2 (`$ nix-env -iA nixos.haskell.packages.ghc8102.trifecta`) doesn't help. Reported the situation at https://gitlab.haskell.org/ghc/ghc/-/issues/15275#note_295437 .
