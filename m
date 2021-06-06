From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskellPackages.reactive-banana: specify dependency versions
Date: Sun, 06 Jun 2021 11:03:40 +0000
Message-ID: <125893.r676853753@nixpkgs.nixlore.dev>
In-Reply-To: <125893@nixpkgs.nixlore.dev>
References: <125893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125893#pullrequestreview-676853753
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you do the following things:

* squash the two commits into one
* Remove `reactive-banana` from `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml`
* Run `./maintainers/scripts/haskell/regenerate-hackage-packages.sh`

This makes the commit history nice and clean and causes the package to be no longer broken. Sorry about the documentation situation, we really need to update that soon.
