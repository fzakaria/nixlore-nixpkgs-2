From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.dulwich: 0.20.14 -> 0.20.15
Date: Wed, 23 Dec 2020 13:23:57 +0000
Message-ID: <107452.c750299129@nixpkgs.nixlore.dev>
In-Reply-To: <107452@nixpkgs.nixlore.dev>
References: <107452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107452#issuecomment-750299129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107452` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- devpi-client
- python37Packages.check-manifest
- python38Packages.check-manifest

  20 packages built:

- breezy (python38Packages.breezy)
- cabal2nix
- dep2nix
- errbot
- flatpak-builder
- hydra-unstable
- klaus (python38Packages.klaus)
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python37Packages.breezy
- python37Packages.dulwich
- python37Packages.klaus
- python38Packages.dulwich
- python39Packages.dulwich
- python39Packages.klaus
- rabbitvcs
- reno
- vcstool
- xandikos

check-manifest
```
ERROR: Could not find a version that satisfies the requirement build>=0.1 (from check-manifest)
```
