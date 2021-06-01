From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] haskellPackages.hakyll: unbreak, jailbreak, patch for pandoc version
Date: Tue, 01 Jun 2021 10:29:13 +0000
Message-ID: <125190.c852014855@nixpkgs.nixlore.dev>
In-Reply-To: <125190@nixpkgs.nixlore.dev>
References: <125190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125190#issuecomment-852014855
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a small clarification in a comment and an update to `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml`, so that re-running `./maintainers/scripts/haskell/regenerate-haskell-packages.sh` won't introduce any regressions.

Hakyll builds on `x86_64-linux`, LGTM.
