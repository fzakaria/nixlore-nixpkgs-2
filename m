From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 22.05
Date: Mon, 09 May 2022 12:21:03 +0000
Message-ID: <172160.c1121028108@nixpkgs.nixlore.dev>
In-Reply-To: <172160@nixpkgs.nixlore.dev>
References: <172160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172160#issuecomment-1121028108
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For Haskell, please remember to target any PRs to the `haskell-updates` branch! **Edit by @dasJ**: I added this hint to the issue description.

Since we've already marked (most) failures as broken, you need to check manually if your favorite package still works, instead of looking at failed builds on Hydra.

Additionally here is a list of more prominent problems (of Hakell packages exposed via top level `pkgs`) to look into, note that some of these are unmaintained and probably not worth fixing / should be removed in the long run.

* [ ] `hyper-haskell` (a problem here is also the electron version used)
* [ ] `jl` (https://github.com/NixOS/nixpkgs/issues/168256)
* [ ] (`hasura-graphql-engine`, mostly blocked on upstream)
* [ ] `krank`
* [ ] `cedille`
* [ ] `diagrams-builder`
* [ ] `glirc`
* [ ] `hedgewars` (exception: fix can go to master)
* [ ] `icepeak`
* [ ] `madlang`
* [ ] `nix-delegate`
* [ ] `nix-deploy`
* [ ] `stack2nix`
* [ ] `stutter`
* [ ] `tweet-hs`
