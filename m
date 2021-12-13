From: "evrim" <evrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openraPackages.engines.bleed fails to compile, install
Date: Mon, 13 Dec 2021 16:02:02 +0000
Message-ID: <150556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150556
X-GitHub-Login: evrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Not my computer this time but *me panics* when openra fails elp! =:*

```
$ nix-env -iA nixos.openraPackages.engines.bleed
installing 'openra-bleed-8ee1102'
this derivation will be built:
  /nix/store/wrxywjw3nmifcvv0m5qkdzaax9gbv6g4-openra-bleed-8ee1102.drv
these 6 paths will be fetched (103.49 MiB download, 374.43 MiB unpacked):
  /nix/store/1l9hyggdfgdqs2bfn059pqq2fwvl3zjq-StyleCop.MSBuild-4.7.49.0
  /nix/store/2f3hijxy1h9y5n94414brfd0x2m59gg4-source
  /nix/store/35saysilknl88pak8777pwr90h479hlb-Newtonsoft.Json-11.0.2
  /nix/store/dmc4i9yjfz1wpwavw67fyzih7xw02bbv-NUnit.Console-3.0.1
  /nix/store/s2z1wjy9y839ip2fv9p0vrn4p951r7f0-mono-6.12.0.122
  /nix/store/xvffhn5z01gkl9gsgh3v9lsaf6ljg1v7-dotnetbuildhelpers
copying path '/nix/store/2f3hijxy1h9y5n94414brfd0x2m59gg4-source' from 'https://cache.nixos.org'...
copying path '/nix/store/s2z1wjy9y839ip2fv9p0vrn4p951r7f0-mono-6.12.0.122' from 'https://cache.nixos.org'...
copying path '/nix/store/dmc4i9yjfz1wpwavw67fyzih7xw02bbv-NUnit.Console-3.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/1l9hyggdfgdqs2bfn059pqq2fwvl3zjq-StyleCop.MSBuild-4.7.49.0' from 'https://cache.nixos.org'...
copying path '/nix/store/xvffhn5z01gkl9gsgh3v9lsaf6ljg1v7-dotnetbuildhelpers' from 'https://cache.nixos.org'...
copying path '/nix/store/35saysilknl88pak8777pwr90h479hlb-Newtonsoft.Json-11.0.2' from 'https://cache.nixos.org'...
building '/nix/store/wrxywjw3nmifcvv0m5qkdzaax9gbv6g4-openra-bleed-8ee1102.drv'...
unpacking sources
unpacking source archive /nix/store/2f3hijxy1h9y5n94414brfd0x2m59gg4-source
source root is source
patching sources
sed: can't read ./configure-system-libraries.sh: No such file or directory
error: builder for '/nix/store/wrxywjw3nmifcvv0m5qkdzaax9gbv6g4-openra-bleed-8ee1102.drv' failed with exit code 2;
       last 5 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/2f3hijxy1h9y5n94414brfd0x2m59gg4-source
       > source root is source
       > patching sources
       > sed: can't read ./configure-system-libraries.sh: No such file or directory
       For full logs, run 'nix log /nix/store/wrxywjw3nmifcvv0m5qkdzaax9gbv6g4-openra-bleed-8ee1102.drv'.
```

### Notify maintainers
@nek0 @SFrijters 

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.7, NixOS, 22.05 (Quokka)`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - channels(root): `"nixos-22.05pre338075.e675946ecde"`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150556
