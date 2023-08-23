From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python310Packages.debugpy
Date: Wed, 23 Aug 2023 21:08:55 +0000
Message-ID: <251045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251045
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build github:nixos/nixpkgs/a2eca347ae1e542af3f818274c38305c1e00604c#python310Packages.debugpy`

### Build log
[paste.sr.ht pastie](https://paste.sr.ht/~x10an14/d213e54972f637ca7c46e0206fa364a32fbbf3f4) (warning: veeery long)

### Additional context
Seems caused by https://github.com/NixOS/nixpkgs/pull/250298?
Also previously reported (if I'm reading the many thousands of lines of output right) to be another instance of https://github.com/NixOS/nixpkgs/issues/230030.

Breaks: [vscode-extensions.ms-python.python](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/editors/vscode/extensions/ms-python.python/default.nix#L80).

### Notify maintainers
@kira-bruneau 

### Metadata
```console
-> $ nix run nixpkgs#nix-info -- -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.8, NixOS, 23.11 (Tapir), 23.11.20230808.844ffa8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - channels(x10an14): `""`
 - nixpkgs: `/nix/store/qx67jipw01zps1rqgmmpl7as1irff275-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251045
