From: "rkoe" <rkoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rpl 1.10: ModuleNotFoundError: No module named 'chardet'
Date: Wed, 20 Apr 2022 19:18:14 +0000
Message-ID: <169473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169473
X-GitHub-Login: rkoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The rpl-package broke recently:
```
$ rpl
Traceback (most recent call last):
  File "/nix/store/6s8s9w0nmbmh8a40ima1w275z7zfchxs-rpl-1.10/bin/.rpl-wrapped", line 30, in <module>
    from chardet.universaldetector import UniversalDetector
ModuleNotFoundError: No module named 'chardet'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. $ nix-env -iA nixos.rpl
2. $ rpl

### Notify maintainers
@teto

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.106, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336847.e387bb3a4d0"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169473
