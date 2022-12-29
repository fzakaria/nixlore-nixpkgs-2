From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: remove overuses of `with lib;`
Date: Thu, 29 Dec 2022 15:04:24 +0000
Message-ID: <208242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208242
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There are many overused `with lib;` expressions on Nixpkgs, especially on NixOS modules. As explained in [this link](https://nix.dev/anti-patterns/language#with-attrset-expression), it is a problematic anti-pattern.

### Steps to reproduce

`rg "with lib;"` or anything like that.

## Technical details

> Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.83, NixOS, 23.05 (Stoat), 23.05.20221222.7ba7b45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

### References

https://nix.dev/anti-patterns/language#with-attrset-expression

https://github.com/NixOS/nix/issues/490

https://github.com/NixOS/nixpkgs/pull/305642

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208242
