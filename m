From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env can't list out paths for pkgsCross.*
Date: Sat, 13 Mar 2021 15:00:57 +0000
Message-ID: <116207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I need to list the out paths of cross compiled packages beforehand which causes an eval error.

**To Reproduce**
Steps to reproduce the behavior:
```
$ nix-env -f . -qaP --attr pkgsCross.aarch64-multiplatform --out-path
error: attribute 'runtimeShell' missing, at nixpkgs/pkgs/top-level/all-packages.nix:524:7
```
**Expected behavior**
List all out paths like ``nix-env -f . -qaP --out-path``.

**Additional context**
I need this feature for nixpkgs-review when cross compiling.

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.0-44-generic, Ubuntu, 20.10 (Groovy Gorilla)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(user): `"home-manager, nixpkgs-21.05pre273332.5df05c902cd"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116207
