From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell.packages.ghc865.base-noprelude is broken (breaks pandoc on ghc865)
Date: Sat, 22 Aug 2020 18:29:03 +0000
Message-ID: <95970.c678675497@nixpkgs.nixlore.dev>
In-Reply-To: <95970@nixpkgs.nixlore.dev>
References: <95970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95970#issuecomment-678675497
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue here is, that that commit bumped the base and base-noprelude version we use (because it bumps default ghc to 8.8).
I am not sure, but I think a fix for this would be to override base-noprelude to 4.12.0.0 in `pkgs/development/haskell-modules/configuration-ghc-8.6.x.nix`
