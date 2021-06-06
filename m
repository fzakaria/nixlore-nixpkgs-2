From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.reactive-banana: specify dependency versions
Date: Sun, 06 Jun 2021 10:55:33 +0000
Message-ID: <125893.c855378979@nixpkgs.nixlore.dev>
In-Reply-To: <125893@nixpkgs.nixlore.dev>
References: <125893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125893#issuecomment-855378979
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ErnestKz Looks like you are on an old version of `haskell-updates` and the version of `cabal2nix-unstable` is too old possibly. I can run the script for as well however.

Edit: Nevermind, using `source` seems not to work, just run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh`.
