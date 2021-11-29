From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [21.11] Revert "nixos/test/boot: nix verify -> nix store verify"
Date: Mon, 29 Nov 2021 00:58:45 +0000
Message-ID: <147789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147789
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This reverts commit 6a4d2207b12c10b768a70f5d57d7dc2e216414eb on `release-21.11` branch.

https://hydra.nixos.org/job/nixos/release-21.11/tested#tabs-constituents
https://hydra.nixos.org/build/159784284
https://hydra.nixos.org/build/159784106
https://hydra.nixos.org/build/159785457
https://hydra.nixos.org/build/159783832

```
machine: must succeed: nix store verify --no-trust -r --option experimental-features nix-command /run/current-system
machine # error: 'store' is not a recognised command
machine # Try 'nix --help' for more information.
```

###### Things done

None.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147789
base-commit: b60abb76f12f81a061b065fa4f2c908ed74db22a
