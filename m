From: "LovingMelody" <LovingMelody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qt5.qtbase
Date: Wed, 26 Apr 2023 18:55:37 +0000
Message-ID: <228371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228371
X-GitHub-Login: LovingMelody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build  qtbase v5.15.8

### Build log
https://gist.github.com/Fuzen-py/582e3192a0a3183f95b744ea0fdcab6a

### Additional context

System is build against [nixos-unstable-small](https://gitlab.com/Fuzen-py/configsreborn/-/blob/b340085a286d95e90c40d869036aafa597537252/flake.lockl)

### Notify maintainers

@qknight @tteggel @periklis @bkchr 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
melody in ~ 
❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/54sf9jdagbqrxzwbj59s8nfr2p7srs6v-nix-info
copying path '/nix/store/54sf9jdagbqrxzwbj59s8nfr2p7srs6v-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.25-xanmod1, NixOS, 23.05 (Stoat), 23.05.20230426.79688fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(aizuzu): `""`
 - channels(melody): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228371
