From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Tue, 02 Nov 2021 19:12:21 +0000
Message-ID: <144197.c958090768@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-958090768
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 144197` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nix-du

  41 packages built:

- bundix
- cabal2nix
- common-updater-scripts
- crate2nix
- crystal2nix
- dep2nix
- dydisnix
- go2nix
- libnixxml
- lispPackages.quicklisp-to-nix
- lispPackages.quicklisp-to-nix-system-info
- nix (nixFlakes ,nixStable ,nix_2_4)
- nix-bundle
- nix-direnv
- nix-index
- nix-pin
- nix-prefetch
- nix-prefetch-bzr
- nix-prefetch-cvs
- nix-prefetch-docker
- nix-prefetch-git
- nix-prefetch-hg
- nix-prefetch-scripts
- nix-prefetch-svn
- nix-serve
- nix-simple-deploy
- nix-template
- nix-update
- nix-update-source
- nix_2_3
- nixos-generators
- nixos-rebuild
- nixos-shell
- nvfetcher
- prefetch-yarn-deps
- python38Packages.nix-kernel
- python39Packages.nix-kernel
- update-nix-fetchgit
- vgo2nix
- vulnix
- yarn2nix
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.7`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixpkgs-21.11pre320922.ee084c02040"`
 - channels(thiagoko): `"nixpkgs-21.11pre325602.51acb65b302"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
