From: "madonius" <madonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SHA Sum of Ideamaker no longer correct
Date: Thu, 29 Apr 2021 18:40:25 +0000
Message-ID: <121185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121185
X-GitHub-Login: madonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Trying to install ideamaker yields:
```
hash mismatch in fixed-output derivation '/nix/store/xvqih5s9b7m5zpclac6zizib4apkv1yl-ideaMaker_4.0.1.4802-ubuntu_amd64.deb':
  wanted: sha256:0a1jcakdglcr4kz0kyq692dbjk6aq2yqcp3i6gzni91k791h49hp
  got:    sha256:1rs8b0l97anz6xhj5nfg4js1npjidyzfiirbdxgggz4mm5lc9qdx
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -I nixpkgs=channel:nixpkgs-unstable -p ideamaker`

**Expected behavior**
Ideamaker is being installed

**Notify maintainers**
@lovesegfault

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.111, NixOS, 20.09.3970.c6f0d282ae4 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(madonius): `"home-manager-20.09, nixpkgs-20.09.3888.4263ba5e133, nixpkgs-unstable-21.05pre283965.665a613811e, sops-nix"`
 - channels(root): `"nixos-20.09.3970.c6f0d282ae4, sops-nix, unstable-21.05pre281538.9e377a6ce42"`
 - nixpkgs: `/home/madonius/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121185
