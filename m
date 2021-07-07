From: "dechnik" <dechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aws-sam-cli: fails to build
Date: Wed, 07 Jul 2021 18:34:09 +0000
Message-ID: <129565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129565
X-GitHub-Login: dechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Requirement not satisfied during build
```
ERROR: Could not find a version that satisfies the requirement click~=7.1 (from aws-sam-cli)
ERROR: No matching distribution found for click~=7.1
builder for '/nix/store/hgb9ngsgkfn27b5f7pa97s23kp547ksy-aws-sam-cli-1.23.0.drv' failed with exit code 1
error: build of '/nix/store/hgb9ngsgkfn27b5f7pa97s23kp547ksy-aws-sam-cli-1.23.0.drv' failed
```

**To Reproduce**
Steps to reproduce the behavior:
1. nix-env -iA nixpkgs.aws-sam-cli

**Notify maintainers**
@lo1tuma 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0-7620-generic, Pop!_OS, 21.04`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.14`
 - channels(lukasz): `"home-manager, nixpkgs-21.11pre300283.f930ea227ce"`
 - nixpkgs: `/home/lukasz/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
attribute:
  aws-sam-cli
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129565
