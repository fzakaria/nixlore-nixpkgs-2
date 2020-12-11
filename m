From: "YuMingLiao" <YuMingLiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: attribute 'happy_1_19_5' missing
Date: Fri, 11 Dec 2020 14:14:37 +0000
Message-ID: <106660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106660
X-GitHub-Login: YuMingLiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
error: attribute 'happy_1_19_5' missing, at /nix/store/pk0rln8wq8jrx1lids6ih1yksikil4b4-nixos-21.03pre257780.e9158eca70a/nixos/pkgs/development/compilers/ghcjs-ng/8.6/dep-overrides.nix:10:13
(use '--show-trace' to show detailed location information)

**To Reproduce**
nix-env -iA nixos.haskell.compiler.ghcjs

**Expected behavior**
ghcjs installed.

**Screenshots**
**Additional context**
Now, happy version is 1.20.0.
And `nixpkgs/pkgs/development/compilers/ghcjs-ng/8.6/dep-overrides.nix` asks for happy_1_19_5

**Notify maintainers**
**Metadata**
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/4h960nnzvs1lpjbd8xg2as3ylvzkphvb-nix-info
copying path '/nix/store/4h960nnzvs1lpjbd8xg2as3ylvzkphvb-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.77, NixOS, 21.03pre253060.a322b32e9d7 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixos-21.03pre257780.e9158eca70a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:

# a list of nixpkgs attributes affected by the problem
attribute:
haskell.packages.ghcjs
haskell.compiler.ghcjs

# a list of nixos modules affected by the problem

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106660
