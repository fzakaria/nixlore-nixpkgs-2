From: "theduke" <theduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Idris2: all compilations fail
Date: Fri, 31 Jul 2020 21:24:49 +0000
Message-ID: <94381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94381
X-GitHub-Login: theduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

There seems to be an issue with the `idris2` `0.2.0` package on `NixOS`.

Trying to compile any source file results in errors, regardless of the file content.

```bash
❯ idris2 -o hello hello.idris
Uncaught error: INTERNAL ERROR: build/ttc/hello.ttc: File Read Error
```

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env -iA nixos.idris2`
2. `touch hello.idris && idris2 -o hello ./hello.idris`

**Expected behavior**

The idris2 compiler works correctly.

**Notify maintainers**

@wchresta 

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.50, NixOS, 20.09pre233323.dc80d7bc4a2 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.09pre233323.dc80d7bc4a2"`
 - channels(theduke): `"home-manager, nixos-20.09pre236419.a45f68ccac4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: idris2
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94381
