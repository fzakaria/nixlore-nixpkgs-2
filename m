From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix does not fetch packages from the binary cache
Date: Tue, 23 Jun 2020 07:15:23 +0000
Message-ID: <91338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91338
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original Title: Nix does not fetch qtwebkit / freecad / kdenlive from the binary cache

**Describe the bug**
```
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [Source/JavaScriptCore/shell/CMakeFiles/testb3.dir/build.make:83: Source/JavaScriptCore/shell/CMakeFiles/testb3.dir/__/b3/testb3.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:879: Source/JavaScriptCore/shell/CMakeFiles/testb3.dir/all] Error 2
make: *** [Makefile:183: all] Error 2
builder for '/nix/store/siw6vm0ygg339h2m9aij9amgv08i2h8s-qtwebkit-5.212-alpha-01-26-2018.drv' failed with exit code 2
cannot build derivation '/nix/store/n1n2zwlch17f91c2pgfqac3530pmlf7y-freecad-0.18.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/70pmqcqar1m8pjfzdmxi75ripbkq4768-kdenlive-19.12.3.drv': 1 dependencies couldn't be built
building '/nix/store/j423rw7v955wcrd0bjw8kc6bs3055hzn-quran.r50980.tar.xz.drv'...
building '/nix/store/l5c6y8q2j86942ky9004dd07h21j2k6m-ragged2e.r51780.tar.xz.drv'...
building '/nix/store/vfrhabi1qrrar9pr3150zfhf1q7lfh08-rtkit-0.13.drv'...
building '/nix/store/5rspm3irk2cdivc2gxvfkj1xrkw9jwvh-snmp.conf.drv'...
cannot build derivation '/nix/store/mlc8szd98ywqblj2gbzynsjlmdm5n8s9-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f3rk6s6iaj87bnc3q939njshqka3b0pl-nixos-system-ghost-20.09pre230335.9480bae3370.drv': 1 dependencies couldn't be built
error: build of '/nix/store/f3rk6s6iaj87bnc3q939njshqka3b0pl-nixos-system-ghost-20.09pre230335.9480bae3370.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. `sudo nixos-rebuild switch --upgrade`

**Expected behavior**
Nix to download the binary from cache.nixos.org

**Screenshots**
![Screenshot](https://i.imgur.com/8Kv0ccQ.png)

**Additional context**
Been trying to update my system for 2 days D:

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.18, NixOS, 20.03.2262.2b417708c28 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre230335.9480bae3370"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91338
