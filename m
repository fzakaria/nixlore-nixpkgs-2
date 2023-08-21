From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `geogebra6`
Date: Mon, 21 Aug 2023 19:10:44 +0000
Message-ID: <250594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250594
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `geogebra6`

### Build log

```
unpacking channels...
unpacking channels...
building Nix...
building the system configuration...
these 19 derivations will be built:
  /nix/store/2d4aazwi27gf6hmj1aiy4m1z62lkml1a-geogebra.desktop.drv
  /nix/store/jdj2mi9r9b377xcix1pwc11q3kinllhr-geogebra-logo.svg.drv
  /nix/store/x9xzf5sak61n6xbnk9w8nm5c5zswql4q-electron-v14.2.9-linux-x64.zip.drv
  /nix/store/kygb2dzwiz3nhf1yd4z1ljhmm5sjjlwf-electron-14.2.9.drv
  /nix/store/z5b43yy7r8p4bfvbr8g1q0bpwyi6fybi-GeoGebra-Linux64-Portable-6-0-745-0.zip.drv
  /nix/store/ak527gkk9zx1dnnyx0394bydy5416qik-geogebra-6-0-745-0.drv
  /nix/store/hwwf2wgaw6qvmp0y1yrlwjl8qa0i6nwy-system-path.drv
  /nix/store/5h9d9dyf0s0h5pklh0jzd9653qqir0ja-unit-accounts-daemon.service.drv
  /nix/store/n4yxnf2y14i4kmgij8szpysq70dm09h1-X-Restart-Triggers.drv
  /nix/store/63hr4llgd75zddzdkzpcyigwar367j9j-unit-polkit.service.drv
  /nix/store/kj4s0x8jbnz82p0nhvry7gn64agk0r3z-dbus-1.drv
  /nix/store/zynfkjf82dndiygpng2p98dpimxqbvr3-X-Restart-Triggers.drv
  /nix/store/cw1c86ngvyz1k97l2vmyqbrwmz9sfvwi-unit-dbus.service.drv
  /nix/store/7ia5mw9j3q6dlznpvmmqgqsxzfrxqywh-user-units.drv
  /nix/store/v0wbjqznbng1c88d8v995s573g6wb5sr-unit-systemd-fsck-.service.drv
  /nix/store/zn72i4zsz2vnhwcqhdvgxhgd400jcxr6-unit-dbus.service.drv
  /nix/store/mx3n0nbh04k7vfk0kj2ww5j7rr08ggm9-system-units.drv
  /nix/store/x4ww6iagazwpr0d4g6cf5yz1hv72cgg7-etc.drv
  /nix/store/ah3j8bv4h4q50qnc56r7crp3mvl698r5-nixos-system-Simon-s-Tuxedo-InfinityBook-14-Gen8-23.05.2947.475d5ae2c4cb.drv
these 22 paths will be fetched (6.65 MiB download, 22.82 MiB unpacked):
  /nix/store/05jrf7nnv3nzv0dmcwi2cq9gnv39wikj-libkrb5-1.20.1-dev
  /nix/store/1c1ghywpi05k5i42n1wqmc7fz2nwbcfh-sqlitebrowser-3.12.2
  /nix/store/4hnv473m55jv6j0pxdawcr5fcc3mgx9f-mirrors-list
  /nix/store/502zy2vrfc1ncgnpqrywb6k589cs37yn-curl-8.1.1-bin
  /nix/store/55i3fg8rv3ppc7l9nml34glgjq33njis-nghttp2-1.51.0-lib
  /nix/store/60yjahg1bx0dhcgxcs2gndyycwchv8pz-openssl-3.0.10-dev
  /nix/store/6m8yldi3j1g7m11k9sh16mzv89mzn300-libkrb5-1.20.1
  /nix/store/94wprji97y2kfb04qrbai14fsvyd4myg-make-binary-wrapper-hook
  /nix/store/f02079fv9arqmzl8dmys8m2dqsi8414b-libssh2-1.11.0
  /nix/store/kxdf0cf0hp44g0gnghddqvqdl40abrlj-curl-8.1.1-man
  /nix/store/m5lrwabwapmmbbg4p5d0wi3jjfckmjib-nghttp2-1.51.0-dev
  /nix/store/ns6r87jr7aniv401p5yb3xi776hn1c4m-nghttp2-1.51.0-bin
  /nix/store/pdc9h5virf325gn96sdwxarzv2s00qq3-openssl-3.0.10
  /nix/store/plbw4jp9wv3bf9vqij235gvxc2dbhj4a-curl-8.1.1-dev
  /nix/store/q8dl3r2mxwhg5x910ixvvs61w6v95q5p-make-shell-wrapper-hook
  /nix/store/rh9k2d6kaq5f39wc21nkvjk2s2nvazkw-openssl-3.0.10-bin
  /nix/store/vfdg65hiv4bwls48588msw8la7452w2q-stdenv-linux
  /nix/store/wwmqmq275l610y513k9f96v4ibv4ym8b-wrap-gapps-hook
  /nix/store/wwzriw5z17sk82cm758r9habbkaz1dhv-curl-8.1.1
  /nix/store/xq4isfp20b1vrdl09fv71wmxll5l4lcd-libssh2-1.11.0-dev
  /nix/store/xvz15kzglj12h3p8jw4yrqrrk7sbjsw1-die-hook
  /nix/store/y6njq1nz4x5wsg01h407qqpy68aicdrf-nghttp2-1.51.0
copying path '/nix/store/1c1ghywpi05k5i42n1wqmc7fz2nwbcfh-sqlitebrowser-3.12.2' from 'https://cache.nixos.org'...
copying path '/nix/store/xvz15kzglj12h3p8jw4yrqrrk7sbjsw1-die-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/vfdg65hiv4bwls48588msw8la7452w2q-stdenv-linux' from 'https://cache.nixos.org'...
building '/nix/store/2d4aazwi27gf6hmj1aiy4m1z62lkml1a-geogebra.desktop.drv'...
copying path '/nix/store/4hnv473m55jv6j0pxdawcr5fcc3mgx9f-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/kxdf0cf0hp44g0gnghddqvqdl40abrlj-curl-8.1.1-man' from 'https://cache.nixos.org'...
copying path '/nix/store/y6njq1nz4x5wsg01h407qqpy68aicdrf-nghttp2-1.51.0' from 'https://cache.nixos.org'...
copying path '/nix/store/ns6r87jr7aniv401p5yb3xi776hn1c4m-nghttp2-1.51.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/6m8yldi3j1g7m11k9sh16mzv89mzn300-libkrb5-1.20.1' from 'https://cache.nixos.org'...
copying path '/nix/store/55i3fg8rv3ppc7l9nml34glgjq33njis-nghttp2-1.51.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/pdc9h5virf325gn96sdwxarzv2s00qq3-openssl-3.0.10' from 'https://cache.nixos.org'...
copying path '/nix/store/q8dl3r2mxwhg5x910ixvvs61w6v95q5p-make-shell-wrapper-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/94wprji97y2kfb04qrbai14fsvyd4myg-make-binary-wrapper-hook' from 'https://cache.nixos.org'...
/nix/store/78wsjj385q6rl3b8yv4s57r4dlvqybs9-geogebra.desktop/share/applications/geogebra.desktop: hint: value "Education;Science;Math" for key "Categories" in group "Desktop Entry" contains more than one main category; application might appear more than once in the application menu
copying path '/nix/store/wwmqmq275l610y513k9f96v4ibv4ym8b-wrap-gapps-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/m5lrwabwapmmbbg4p5d0wi3jjfckmjib-nghttp2-1.51.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/05jrf7nnv3nzv0dmcwi2cq9gnv39wikj-libkrb5-1.20.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f02079fv9arqmzl8dmys8m2dqsi8414b-libssh2-1.11.0' from 'https://cache.nixos.org'...
copying path '/nix/store/rh9k2d6kaq5f39wc21nkvjk2s2nvazkw-openssl-3.0.10-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/wwzriw5z17sk82cm758r9habbkaz1dhv-curl-8.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/60yjahg1bx0dhcgxcs2gndyycwchv8pz-openssl-3.0.10-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/502zy2vrfc1ncgnpqrywb6k589cs37yn-curl-8.1.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/xq4isfp20b1vrdl09fv71wmxll5l4lcd-libssh2-1.11.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/plbw4jp9wv3bf9vqij235gvxc2dbhj4a-curl-8.1.1-dev' from 'https://cache.nixos.org'...
building '/nix/store/z5b43yy7r8p4bfvbr8g1q0bpwyi6fybi-GeoGebra-Linux64-Portable-6-0-745-0.zip.drv'...
building '/nix/store/x9xzf5sak61n6xbnk9w8nm5c5zswql4q-electron-v14.2.9-linux-x64.zip.drv'...
building '/nix/store/jdj2mi9r9b377xcix1pwc11q3kinllhr-geogebra-logo.svg.drv'...

trying https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-6-0-745-0.zip

trying https://github.com/electron/electron/releases/download/v14.2.9/electron-v14.2.9-linux-x64.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed

trying http://static.geogebra.org/images/geogebra-logo.svg
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0   146    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404

trying https://web.archive.org/web/20221126110648/https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-6-0-745-0.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  6523  100  6523    0     0  80027      0 --:--:-- --:--:-- --:--:-- 80530
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (35) Recv failure: Connection reset by peer
error: cannot download GeoGebra-Linux64-Portable-6-0-745-0.zip from any mirror
error: builder for '/nix/store/z5b43yy7r8p4bfvbr8g1q0bpwyi6fybi-GeoGebra-Linux64-Portable-6-0-745-0.zip.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/ak527gkk9zx1dnnyx0394bydy5416qik-geogebra-6-0-745-0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hwwf2wgaw6qvmp0y1yrlwjl8qa0i6nwy-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ah3j8bv4h4q50qnc56r7crp3mvl698r5-nixos-system-Simon-s-Tuxedo-InfinityBook-14-Gen8-23.05.2947.475d5ae2c4cb.drv' failed to build
```

### Notify maintainers

@voidIess
@sikmir

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.46, NixOS, 23.05 (Stoat), 23.05.2947.475d5ae2c4cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/250594
