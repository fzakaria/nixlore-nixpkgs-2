From: "regadas" <regadas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SBT 1.4.0 fails on darwin
Date: Sun, 11 Oct 2020 07:02:03 +0000
Message-ID: <100211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100211
X-GitHub-Login: regadas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Installing the latest SBT is not possible.
```
stripping (with command strip and flags -S) in /nix/store/g3ai002g4a6zgjmk95544f2c9zyyrs66-sbt-1.4.0/bin
patching script interpreter paths in /nix/store/g3ai002g4a6zgjmk95544f2c9zyyrs66-sbt-1.4.0
/nix/store/g3ai002g4a6zgjmk95544f2c9zyyrs66-sbt-1.4.0/share/sbt/bin/sbt: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/smimdn17mp2ih6nfxwl78mswwdkmcm56-bash-4.4-p23/bin/bash"
automatically fixing dependencies for ELF files
/nix/store/55c00263gp878sbp5qzrjwl09ppljzqx-auto-patchelf-hook/nix-support/setup-hook: line 210: -l: command not found
builder for '/nix/store/9dhah1mwz8x7iql5nqi485s1018nv1yh-sbt-1.4.0.drv' failed with exit code 127
cannot build derivation '/nix/store/csp5mzzkca54c4m4izzvlnwy87rggk0c-home-manager-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p0qx75n4nqa9rh4mrnqpqgxs5szqxyld-home-manager-generation.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c93m9821pipbyd9584gl4msj5j3p9yh9-activation-regadas.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/005lvrzmnbj95kydl4m8bsga9gvx61wa-darwin-system-21.03pre245942.89281dd1dfe+darwin4.0000000.drv': 1 dependencies couldn't be built
error: build of '/nix/store/005lvrzmnbj95kydl4m8bsga9gvx61wa-darwin-system-21.03pre245942.89281dd1dfe+darwin4.0000000.drv' failed
```
**To Reproduce**
```
nix-env -f $NIXPKGS -iA sbt
```
**Expected behavior**
Install is successful

**Notify maintainers**

**Metadata**
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(regadas): `"darwin, home-manager, nixpkgs-21.03pre245942.89281dd1dfe"`
 - nixpkgs: `/Users/regadas/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100211
