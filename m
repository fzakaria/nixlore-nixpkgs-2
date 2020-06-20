From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Onlykey package broken
Date: Sat, 20 Jun 2020 15:12:57 +0000
Message-ID: <91175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91175
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Attempting to installing the onlykey package via options fails with the following error:

```
error: undefined variable 'builtin' at /nix/var/nix/profiles/per-user/root/channels/nixos/nixos/modules/hardware/onlykey.nix:29:32
(use '--show-trace' to show detailed location information)
```

**To Reproduce**
Steps to reproduce the behavior:
1. Add `hardware.onlykey.enable = true;` to your nixos config.
2. Run `nixos-rebuild switch --upgrade`

**Expected behavior**
The necessary packages for Onlykey should be installed.

**Maintainer Mentions**

@yrashk

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91175
