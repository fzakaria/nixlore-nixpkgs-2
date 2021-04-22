From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dupeguru-4.0.4 fails with `ModuleNotFoundError: No module named 'PyQt5.sip'`
Date: Thu, 22 Apr 2021 11:32:47 +0000
Message-ID: <120203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120203
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running `dupeguru` gives the following error message:
```
Traceback (most recent call last):
  File "/nix/store/v1ihja6qqm6wdlnp6gj72si76wwycsz0-dupeguru-4.0.4/share/dupeguru/.run.py-wrapped", line 13, in <module>
    from PyQt5.QtCore import QCoreApplication, QSettings
ModuleNotFoundError: No module named 'PyQt5.sip'
```
**To Reproduce**
Steps to reproduce the behavior:
1. Install `dupeguru`.
2. Run `dupeguru`.

**Notify maintainers**
@novoxudonoser

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.29, NixOS, 21.05pre283367.0a5f5bab0e0 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(dominik): `"home-manager"`
 - channels(root): `"nixos-21.05pre283367.0a5f5bab0e0, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/120203
