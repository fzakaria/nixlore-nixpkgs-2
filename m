From: "fx-chun" <fx-chun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ethminer: does not build on master
Date: Fri, 06 Aug 2021 21:54:38 +0000
Message-ID: <132941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132941
X-GitHub-Login: fx-chun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Looks like the recent `ethash` version bump is not compatible with the `ethminer` build.  Workaround is to build off an older version of `ethash` (last worked with `v0.6.0`).

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A ethminer` in current nixpkgs

### Expected behavior
The derivation for `ethminer` builds on Linux. 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.134, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.11pre306003.c464dc811ba, nixos-stable-21.05.2075.ff1ea3a36c1"`
 - channels(noneucat): `"nixos-stable-21.05.1817.2262d7863a6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: pkgs.ethminer
# a list of nixos modules affected by the problem
module: services.ethminer
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132941
