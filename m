From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 8086tiny (or tiny8086?): src & homepage broken
Date: Thu, 04 Jun 2020 15:31:47 +0000
Message-ID: <89485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89485
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Homepage is down, current src link is dead. Project moved to the author's GitHub.
https://github.com/adriancable/8086tiny

> `# TODO: add support for a locally made BIOS`

And I guess the whole derivation could need some updating in general, hasn't really been touched much in more than 6 years. :stuck_out_tongue_winking_eye: 

---

I have no clue how to even use this package. It's one of the first you see on the "Search NixOS Packages" webpage though, and the dead links & abandoned expression has been a thorn in my eye for awhile now. I'll prolly step up and fix it myself in afew months if noone else wants to do it.

**To Reproduce**
Steps to reproduce the behavior:
1. Check package expression / search on NixOS packages page.
2. Check any of the links.

Installation itself still works.

**Expected behavior**
A maintained package. :slightly_frowning_face: 

**Screenshots**
Not really applicable.

**Additional context**
See above.

**Notify maintainers**
@AndersonTorres 

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-74-generic, Ubuntu, 18.04.4 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(bt1cn): `"nixpkgs-20.09pre226586.571212eb839"`
 - nixpkgs: `/home/bt1cn/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: tiny8086
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89485
