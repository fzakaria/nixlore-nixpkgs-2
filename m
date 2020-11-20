From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bolt: doesn't pass tests after latest version bump
Date: Fri, 20 Nov 2020 23:06:27 +0000
Message-ID: <104429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104429
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
bolt 0.9 appears to have broken/flaky tests. As of #103213 I cannot rebuild my system. Hydra fails in the same way: https://hydra.nixos.org/build/130437438

**To Reproduce**
Build bolt-0.9, (hopefully) observe test failure.

**Expected behavior**
Bolt passes tests/has tests disabled.

**Screenshots**
N/A

**Additional context**
N/A

**Notify maintainers**
@callahad

**Metadata**
```
 nix-shell -p nix-info --run "nix-info -m"                                                 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.9.8, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"nixpkgs-maxine, home-manager"`
 - channels(maxine): `"home-manager"`
 - nixpkgs: `/var/run/current-system/systems/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104429
