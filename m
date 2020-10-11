From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium build fails, No space left on device
Date: Sun, 11 Oct 2020 22:46:39 +0000
Message-ID: <100281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100281
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The build of chromium fails with the error

> No space left on device

**To Reproduce**
Steps to reproduce the behavior:
1. nix-build 'https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz' -A chromium

**Expected behavior**
Nix builds packages with the resources available

**Screenshots**
![Screenshot from 2020-10-12 00-37-44](https://user-images.githubusercontent.com/91113/95692002-cf863580-0c23-11eb-81d4-22a237b89ec3.png)

The strange thing is that `/tmp` and the RAM don't seem full!
So it's not the same issue as https://github.com/NixOS/nixpkgs/issues/54707

**Additional context**
Maybe Chromium is a special case? How many resources does it need?

**Notify maintainers**
@primeos

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.13, NixOS, 20.09beta992.7badbf18c45 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"home-manager-20.09, nixos-20.09beta992.7badbf18c45, nixos-hardware, nixos-unstable-21.03pre246062.420f89ceb26"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: chromium
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100281
