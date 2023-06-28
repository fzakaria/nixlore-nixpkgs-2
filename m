From: "bayazidbh" <bayazidbh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ibm-plex
Date: Wed, 28 Jun 2023 09:11:35 +0000
Message-ID: <240306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240306
X-GitHub-Login: bayazidbh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *ibm-plex*

### Build log

log
```
nix-channel --update && home-manager switch -b bak
unpacking channels...
these 23 derivations will be built:
  /nix/store/189ssw0m986bsifaxyzxsb1zj3rrr5c5-winetricks-20230212-fish-completions.drv
  /nix/store/2y5bqz7hiksngnkk0gjv9nszia10bc2i-z.fish.drv
  /nix/store/31d9a2ahj2f0a0ndmcivb8ab0q9024id-zsync-0.6.2-fish-completions.drv
  /nix/store/xnd8r4hpkxyyd09r0f03yl3xnc31fxax-source.drv
  /nix/store/76a5ciq591xq21mcixyra0kdnv4ssb6x-ibm-plex-6.3.0.drv
  /nix/store/3s3ynbmzvfgq1lr1q578axh6prsdjb1v-ibm-plex-6.3.0-fish-completions.drv
  /nix/store/ydknm2kv3d5q72vjlrjczyc0q5lpp3bj-zerotierone-1.10.6.drv
  /nix/store/3vkiv9qq2bvv9gbbwxwhrzb3hn93phid-zerotierone-1.10.6-fish-completions.drv
  /nix/store/cm8ivxr8ld3ncg38r647rpw7g2frk7sz-home-manager-path.drv
  /nix/store/4c1y4f9wlsaf0z70x6n68xw23nl5hldf-activation-script.drv
  /nix/store/6llg6p73izkfhki3d2kklfarcmhsnp6i-wine-fonts-8.0.1-fish-completions.drv
  /nix/store/77acc7jc7vp7p9y9fl7kyncskrvqa659-wine-wow-8.10-staging-fish-completions.drv
  /nix/store/hb670r60bnn2zi0jlfndxl7b46hd0lk9-steamtinkerlaunch-12.12-fish-completions.drv
  /nix/store/n7gzyp05v78cyfghd1k1gh9g5jg1cad2-yad-13.0-fish-completions.drv
  /nix/store/szdnb8lr7yxacx6vibc2933psjjw2yji-zsh-5.9-fish-completions.drv
  /nix/store/77c7905cii7hz09q31skfp4zghg3b4am-fenglengshun-fish-completions.drv
  /nix/store/d641xbslf515llip8aal0g2j1jcks6af-man-paths.drv
  /nix/store/chqs5ygnx6bxn31vjn5r7hv14m1lsryq-man-cache.drv
  /nix/store/8saab1jg10zwl9impi12dm53vy9ia86y-hm_.manpath.drv
  /nix/store/fj0rk6l8zlbkpwrlw72m7r8sxpm4358y-tide.fish.drv
  /nix/store/miw3qsb6bkzx6anfp1mi62v9kkbqp6gj-sponge.fish.drv
  /nix/store/xihi94zp9k1anxb4hfkcf27f0hny4l5c-home-manager-files.drv
  /nix/store/6nrbx8l3djr9m971x8y37vg3gn1iwvyl-home-manager-generation.drv
building '/nix/store/miw3qsb6bkzx6anfp1mi62v9kkbqp6gj-sponge.fish.drv'...
building '/nix/store/xnd8r4hpkxyyd09r0f03yl3xnc31fxax-source.drv'...

trying https://github.com/IBM/plex/releases/download/v6.3.0/OpenType.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 34.8M  100 34.8M    0     0  7811k      0  0:00:04  0:00:04 --:--:-- 12.4M
unpacking source archive /build/OpenType.zip
error: hash mismatch in fixed-output derivation '/nix/store/xnd8r4hpkxyyd09r0f03yl3xnc31fxax-source.drv':
         specified: sha256-VwJyZMH10FXDxc7T7m8sl7raUlrarSM0Snjruo1ICHU=
            got:    sha256-RvD/aeZrvltJiuAHqYMNaRsjLgTdcC1/5zqlcd4qKAA=
error: 1 dependencies of derivation '/nix/store/76a5ciq591xq21mcixyra0kdnv4ssb6x-ibm-plex-6.3.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cm8ivxr8ld3ncg38r647rpw7g2frk7sz-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3s3ynbmzvfgq1lr1q578axh6prsdjb1v-ibm-plex-6.3.0-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d641xbslf515llip8aal0g2j1jcks6af-man-paths.drv' failed to build
building '/nix/store/hb670r60bnn2zi0jlfndxl7b46hd0lk9-steamtinkerlaunch-12.12-fish-completions.drv'...
error: 1 dependencies of derivation '/nix/store/6nrbx8l3djr9m971x8y37vg3gn1iwvyl-home-manager-generation.drv' failed to build
```
### Additional context

Tried on KDE neon, Nix installed through Determinate's installer, configured with home-manager, using this [home.nix](https://github.com/bayazidbh/home-manager/blob/main/home.nix) config file.

Seems to be hash mismatch?

### Notify maintainers

@keenanweaver

### Metadata
```console
nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/k57fgpvjv1z5lk7w5p5lhp9ikvj04i0i-nix-info
copying path '/nix/store/k57fgpvjv1z5lk7w5p5lhp9ikvj04i0i-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.34-x64v3-xanmod1, KDE neon, 5.27, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(fenglengshun): `"home-manager, nixgl, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/c6mm252czj809xzjvg2i9bqmizd2kq6f-source````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/240306
