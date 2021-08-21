From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Set dontCheck on haskellPackages.monomer
Date: Sat, 21 Aug 2021 16:03:21 +0000
Message-ID: <135082.c903137799@nixpkgs.nixlore.dev>
In-Reply-To: <135082@nixpkgs.nixlore.dev>
References: <135082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135082#issuecomment-903137799
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of things:

* Can you rebase on `haskell-updates` and retarget your PR (best using `git rebase -i $(git merge-base origin/master origin/haskell-updates)` whilst deleting all unrelated commits)? I've just now updated `cabal2nix-unstable` on there and regenerated the package set, so your changes should be applied.
* Make sure that your commit messages match the [Contributing guideline](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
