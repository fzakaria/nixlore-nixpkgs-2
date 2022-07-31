From: "baduhai" <baduhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: itch: build failure on linux.
Date: Sun, 31 Jul 2022 22:03:58 +0000
Message-ID: <184353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184353
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *itch*

### Build log
```
building '/nix/store/wq2arc9bnmjq503i2xrfz1hb6gniacmn-itch.patch.drv'...
building '/nix/store/h553ji2nzw0j5nchxx39vsssnz70yrpm-source.drv'...

trying https://aur.archlinux.org/cgit/aur.git/plain/itch.patch?h=itch-bin&id=0b181454567029141749f870880b10093216e133
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying https://broth.itch.ovh/itch/linux-amd64/25.5.1/itch.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
building '/nix/store/ahm3x9vbz6vkljnvb8ryw8z6alzb4c6c-source.drv'...
exporting https://github.com/itchio/itch.git (rev v25.5.1) into /nix/store/srx1vwxq0h2a4q8i1811mi3znqndsbfz-source
Initialized empty Git repository in /nix/store/srx1vwxq0h2a4q8i1811mi3znqndsbfz-source/.git/
100  2614  100  2614    0     0   5103      0 --:--:-- --:--:-- --:--:--  5095
remote: Enumerating objects: 110, done.
remote: Counting objects: 100% (110/110), done.
remote: Compressing objects: 100% (92/92), done.
remote: Total 110 (delta 0), reused 77 (delta 0), pack-reused 0
Receiving objects: 100% (110/110), 23.84 KiB | 23.84 MiB/s, done.
From https://github.com/itchio/itch
 * tag               v25.5.1    -> FETCH_HEAD
100   635    0   635    0     0    512      0 --:--:--  0:00:01 --:--:--   512
remote: Enumerating objects: 47, done.
remote: Counting objects: 100% (47/47), done.
remote: Compressing objects: 100% (44/44), done.
remote: Total 47 (delta 1), reused 29 (delta 1), pack-reused 0
Receiving objects: 100% (47/47), 465.76 KiB | 951.00 KiB/s, done.
Resolving deltas: 100% (1/1), done.
Updating files: 100% (48/48), done.
Switched to a new branch 'fetchgit'
removing `.git'...
error: hash mismatch in fixed-output derivation '/nix/store/ahm3x9vbz6vkljnvb8ryw8z6alzb4c6c-source.drv':
         specified: sha256-1L6STTBHA9xL9IaERaH2OTvurTSng1D+P3KoW0ucEJc=
            got:    sha256-DZBmf8fe0zw5uiQjNKXw8g/vU2hjNDa87z/7XuhyXog=
error: 1 dependencies of derivation '/nix/store/rxk4jqgd1pcd3368sq6yylngqxbcmsl4-itch-25.5.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1i1va83a4r48qkgc5qmvbwi5n9pirpja-itch-25.5.1_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/n86w0n5h1z206b4bchn6mkww9xb63201-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/76s8qjl2frbzcgvz4xc092r5xcrlm6ns-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xaw7fsfjffg0jlhn9bmaczvjwjj5r629-nixos-system-rotterdam-22.11pre395754.2a93ea177c3.drv' failed to build
```

### Notify maintainers
@pasqui23

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.14-zen1, NixOS, 22.11 (Raccoon), 22.11pre395754.2a93ea177c3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(foxtrot): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184353
