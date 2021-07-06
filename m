From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.typer does not support click v8
Date: Tue, 06 Jul 2021 21:18:09 +0000
Message-ID: <129479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129479
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
typer is incompatible with click 8: https://github.com/tiangolo/typer/issues/280

**Steps to reproduce**
```
$ nix-shell -p python3Packages.typer
...
ERROR: Could not find a version that satisfies the requirement click<7.2.0,>=7.1.1 (from typer)
ERROR: No matching distribution found for click<7.2.0,>=7.1.1
builder for '/nix/store/lzz3rbni4xfpksmqlk8filkkch5z2gaw-python3.8-typer-0.3.2.drv' failed with exit code 1
```
**Notify maintainers**
@winpat

**Metadata**
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-1160.25.1.el7.x86_64, Red Hat Enterprise Linux Server, 7.9 (Maipo)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.12`
 - channels(root): `"nixpkgs-21.11pre300649.3e0ce8c5d47"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pythonPackages.typer
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129479
