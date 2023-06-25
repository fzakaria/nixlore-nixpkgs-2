From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchgit: add a default NIX_BUILD_CORES variable
Date: Sun, 25 Jun 2023 04:16:52 +0000
Message-ID: <239523.c1605861291@nixpkgs.nixlore.dev>
In-Reply-To: <239523@nixpkgs.nixlore.dev>
References: <239523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239523#issuecomment-1605861291
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 239523` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- haskellPackages.update-nix-fetchgit
- haskellPackages.update-nix-fetchgit.doc
- update-nix-fetchgit

  26 packages built:

- bundix
- cabal2nix
- crate2nix
- crystal2nix
- dep2nix
- go2nix
- go2nix.man
- haskellPackages.cabal2nix-unstable
- lua51Packages.luarocks-nix
- luarocks-nix (luaPackages.luarocks-nix)
- lua53Packages.luarocks-nix
- lua54Packages.luarocks-nix
- luajitPackages.luarocks-nix
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nix-update-source.dist
- nix-update.dist
- npins
- prefetch-yarn-deps
- swiftpm2nix
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- update-python-libraries
- yarn2nix
