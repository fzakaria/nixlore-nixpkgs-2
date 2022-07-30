From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: cabal2json
Date: Sat, 30 Jul 2022 09:49:07 +0000
Message-ID: <181242.c1200126545@nixpkgs.nixlore.dev>
In-Reply-To: <181242@nixpkgs.nixlore.dev>
References: <181242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181242#issuecomment-1200126545
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, my bad.

Then the commit message should replace `haskellPackages` with `haskell.packages.ghc8107` imo.
Besides, if `haskellPackages.cabal2json` stays broken it should not be removed from the `broken.yaml`. Instead, we should use `markUnbroken` in the `configiguration-8.10.x.nix`.
