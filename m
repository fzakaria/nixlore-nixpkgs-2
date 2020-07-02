From: "gustavderdrache" <gustavderdrache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: w32api fails to build on mingwW64
Date: Thu, 02 Jul 2020 03:07:46 +0000
Message-ID: <91983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91983
X-GitHub-Login: gustavderdrache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The derivation `windows.w32api` fails to build for 64-bit mingw targets.

**To Reproduce**
Steps to reproduce the behavior:
1. `$ nix-build '<nixpkgs>' -A pkgsCross.mingwW64.windows.w32api`

**Expected behavior**
The w32api derivation builds like it does for `pkgsCross.mingw32`.

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.0-7648-generic, Pop!_OS, 19.10`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(gustavderdrace): `"nixpkgs-20.09pre232692.7db146538e4"`
 - nixpkgs: `/home/gustavderdrache/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91983
