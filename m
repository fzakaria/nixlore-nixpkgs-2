From: "KKlochko" <KKlochko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scilab package won't work
Date: Wed, 31 Aug 2022 18:01:09 +0000
Message-ID: <189148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189148
X-GitHub-Login: KKlochko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I get this error:
error: Package ‘scilab-4.1.2’ in /nix/var/nix/profiles/per-user/root/channels/nixos/pkgs/applications/science/math/scilab/default.nix:62 is marked as broken, refusing to evaluate.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p scilab

### Expected behavior
I expect to get the valid package.

### Metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.60, NixOS, 22.05 (Quokka), 22.05.2583.00e376e3f3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189148
