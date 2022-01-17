From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ronn: make manpages reproducible
Date: Mon, 17 Jan 2022 13:01:05 +0000
Message-ID: <155363.c1014503914@nixpkgs.nixlore.dev>
In-Reply-To: <155363@nixpkgs.nixlore.dev>
References: <155363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155363#issuecomment-1014503914
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 155363` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- atinout
- ddar
- update-nix-fetchgit
- vulnix

  26 packages built:

- actionlint
- automirror
- blogc
- bundix
- bupstash
- cabal2nix
- cargo-update
- cpcfs
- crate2nix
- dep2nix
- flock
- geteltorito
- git-lfs
- github-backup
- go2nix
- httplz
- ipcalc
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update-source
- nvfetcher
- prefetch-yarn-deps
- ronn
- roundup
- vgo2nix
- yarn2nix

Failures seem unrelated to changes in this PR.
