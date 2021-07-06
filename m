From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: My NixOS system reports incorrect hashes
Date: Tue, 06 Jul 2021 19:37:33 +0000
Message-ID: <129471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129471
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Example: https://github.com/NixOS/nixpkgs/pull/128801

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-prefetch- ...*

**Expected behavior**
Correct hashes.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.44, NixOS, 21.05.20210620.e3c88e2 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - nixpkgs: `/nix/store/d46sya9jav92y1frlx3m1wz3rxx39wi6-source`
```

This has happened to me a few times over the years. Any advice?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/129471
