From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox: about:crashes don't work
Date: Tue, 29 Dec 2020 16:44:58 +0000
Message-ID: <107889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107889
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Firefox crashed because my disk was full. I wanted to submit a crash report, but the site the documentation mentions don't exist.

https://support.mozilla.org/en-US/kb/mozillacrashreporter

**To Reproduce**
Steps to reproduce the behavior:
1. open `about:crashes` in firefox

**Expected behavior**
firefox works like an official release

**Screenshots**
![Screenshot from 2020-12-29 17-21-55](https://user-images.githubusercontent.com/91113/103299630-41894200-49fd-11eb-9cba-28f04c80ef9c.png)

**Additional context**
Add any other context about the problem here.

**Notify maintainers**
@eelco

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.1, NixOS, 21.03.git.173696f216f (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager-20.09, nixos-20.09.2344.a3a3dda3bac, nixos-hardware, nixos-unstable-21.03pre257780.e9158eca70a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107889
