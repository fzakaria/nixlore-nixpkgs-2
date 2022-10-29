From: "llirium" <llirium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librewolf-unwrapped-106.0.1-1 fails to build on aarch64; Raspberry Pi 4
Date: Sat, 29 Oct 2022 21:03:36 +0000
Message-ID: <198531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198531
X-GitHub-Login: llirium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build librewolf-unwrapped-106.0.1-1

### Build log
https://gist.github.com/llirium/0b90cbdd067e77a048db94d80fa9c24d

### Notify maintainers
@squalus 

### Metadata
[llirium@hostname:~]$ nix-shell -p nix-info --run "nix-info -m"
these 5 paths will be fetched (0.35 MiB download, 1.80 MiB unpacked):
  /nix/store/43v65lf5pwgh7mv2jgki6jgz563gi31x-hook
  /nix/store/9k9cklb49ka9mrp0kcpq8sfpam5hh5cl-gnu-config-2021-01-25
  /nix/store/a0kn4p6wq7vhjqf6x78jlfz7srfj20g4-stdenv-linux
  /nix/store/d1crb0sl1dv2xpcy5n033j1q729v6qmf-bash-interactive-5.1-p16-dev
  /nix/store/kf3nn5rnynbllgbwz8f5blx63yb59j1c-gnumake-4.3
copying path '/nix/store/d1crb0sl1dv2xpcy5n033j1q729v6qmf-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/9k9cklb49ka9mrp0kcpq8sfpam5hh5cl-gnu-config-2021-01-25' from 'https://cache.nixos.org'...
copying path '/nix/store/kf3nn5rnynbllgbwz8f5blx63yb59j1c-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/43v65lf5pwgh7mv2jgki6jgz563gi31x-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/a0kn4p6wq7vhjqf6x78jlfz7srfj20g4-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.32, NixOS, 22.05 (Quokka), 22.05.3848.c132d0837df`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198531
