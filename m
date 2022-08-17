From: "kir68k" <kir68k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sage does not build due to a dependency
Date: Wed, 17 Aug 2022 12:58:38 +0000
Message-ID: <187116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187116
X-GitHub-Login: kir68k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build nixpkgs#sage`
2. `ERROR: No matching distribution found for mistune<2,>=0.8.1`

### Build log
```
https://gist.github.com/rxfrxctxd/40fff6b9192eb84945ea5fbdc2e1ba73
https://hydra.nixos.org/build/187432703/nixlog/1
```
### Notify maintainers
@timokau @omasanori @7c6f434c @collares

### Metadata
```console
[user@system:~]$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.15-zen1, NixOS, 22.11 (Raccoon), 22.11.20220815.af9e000`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187116
