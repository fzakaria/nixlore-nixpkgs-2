From: "drmrcol" <drmrcol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `emacsPackages.map` fails due to hash mismatch
Date: Wed, 23 Feb 2022 15:52:02 +0000
Message-ID: <161544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161544
X-GitHub-Login: drmrcol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixos-rebuild switch --upgrade` fails due to hash mismatch

```
hash mismatch in fixed-output derivation '/nix/store/840nz9r58dw9nqqnp14x8pcfkhmic3k8-map-3.2.1.tar':
  wanted: sha256:1vy231m2fm5cgz5nib14ib7ifprajhnbmzf6x4id48h2491m1n24
  got:    sha256:1zj0y3nvkrd2v43za214xr3h9z6wyp7r5s6nf5g1pj272yb871d1
```

### Steps to reproduce

nixos-rebuild switch --upgrade

## Technical details

% nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.98, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336103.40ef692a55b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161544
