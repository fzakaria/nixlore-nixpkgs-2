From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failing test: nixosTests.unit-php
Date: Sat, 08 May 2021 22:29:06 +0000
Message-ID: <122257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122257
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```console
nix-build -A nixosTests.unit-php
error:
       Failed assertions:
       - Exactly one of users.users.testuser.isSystemUser and users.users.testuser.isNormalUser must be set.
(use '--show-trace' to show detailed location information)
```
**Additional context**
Detected in the context of: https://github.com/NixOS/nixpkgs/pull/122201

**Notify maintainers**

**Metadata**
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.0-7642-generic, Pop!_OS, 20.10`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210308_1c0e3e4`
 - channels(blaggacao): `"nixpkgs-20.09.3454.60b18a066e8, home-manager-20.09"`
 - nixpkgs: `/home/blaggacao/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- nixosTests.unit-php
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122257
