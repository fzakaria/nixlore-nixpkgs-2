From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pureref
Date: Wed, 22 Mar 2023 18:41:28 +0000
Message-ID: <222590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222590
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *pureref*

### Build log
```
these 6 derivations will be built:
  /nix/store/k1q8lfx6awj63prd8a11kn0yrjg4xpnf-PureRef-1.11.1_x64.Appimage.drv
  /nix/store/jz659zq9ziy6mv7dzmhx5ipzb01f6bc1-pureref-1.11.1-extracted.drv
  /nix/store/2wxw73mq3zdx24f3lbm0gc950h8mi634-pureref-1.11.1-init.drv
  /nix/store/a2bah4zxshbz1qdvckja3vvq3i32q0nz-pureref-1.11.1-fhs.drv
  /nix/store/9zsbfs69wd556zp9maiaykadbf0m8bxh-pureref-1.11.1.drv
  /nix/store/pya596il8k1453pwipm1xhhcsi29nzva-pureref-1.11.1.drv
building '/nix/store/a2bah4zxshbz1qdvckja3vvq3i32q0nz-pureref-1.11.1-fhs.drv'...
building '/nix/store/k1q8lfx6awj63prd8a11kn0yrjg4xpnf-PureRef-1.11.1_x64.Appimage.drv'...

***
Unfortunately, we cannot download file PureRef-1.11.1_x64.Appimage automatically.
Please go to https://www.pureref.com/download.php to download it yourself, and add it to the Nix store
using either
  nix-store --add-fixed sha256 PureRef-1.11.1_x64.Appimage
or
  nix-prefetch-url --type sha256 file:///path/to/PureRef-1.11.1_x64.Appimage

***

error: builder for '/nix/store/k1q8lfx6awj63prd8a11kn0yrjg4xpnf-PureRef-1.11.1_x64.Appimage.drv' failed with exit code 1;
       last 10 log lines:
       > ***
       > Unfortunately, we cannot download file PureRef-1.11.1_x64.Appimage automatically.
       > Please go to https://www.pureref.com/download.php to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 PureRef-1.11.1_x64.Appimage
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/PureRef-1.11.1_x64.Appimage
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/k1q8lfx6awj63prd8a11kn0yrjg4xpnf-PureRef-1.11.1_x64.Appimage.drv'.
error: 1 dependencies of derivation '/nix/store/jz659zq9ziy6mv7dzmhx5ipzb01f6bc1-pureref-1.11.1-extracted.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2wxw73mq3zdx24f3lbm0gc950h8mi634-pureref-1.11.1-init.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9zsbfs69wd556zp9maiaykadbf0m8bxh-pureref-1.11.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pya596il8k1453pwipm1xhhcsi29nzva-pureref-1.11.1.drv' failed to build
```
### Notify maintainers
@ElnuDev

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[sogreatandpowerful@ProbabilityWaveFunction:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.3-xanmod1, NixOS, 23.05 (Stoat), 23.05pre466020.60c1d71f2ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - channels(sogreatandpowerful): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/222590
