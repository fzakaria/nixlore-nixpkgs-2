From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.polysemy-zoo: fix dependencies
Date: Wed, 07 Sep 2022 14:53:56 +0000
Message-ID: <190058.r1099322576@nixpkgs.nixlore.dev>
In-Reply-To: <190058@nixpkgs.nixlore.dev>
References: <190058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190058#pullrequestreview-1099322576
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for taking the time to try to fix this.

Just a couple things:

- This `hackage-packages.nix` file is auto-generated, and will be overwritten if you edit it manually.  Instead, you'll need to make changes in the other files in this this same directory (e.g. `configuration-common.nix` and others).
- We generally try to have all Haskell-related PRs coming to the `haskell-updates` branch.  Could you rebase on `haskell-updates` and change the base branch here on GitHub?
- The commit message and PR title should be `haskellPackages.polysemy-zoo: fix dependencies`, since `polysemy-zoo` isn't a top-level package.  (This is sort of a nit-pick, but ofborg does use this info to test the package, so it is nice to get right).

Other comments inline.
