From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pyside6
Date: Sun, 01 Oct 2023 17:01:27 +0000
Message-ID: <258442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258442
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build pyside6
2. fail

### Build log

https://gist.github.com/pearsche/0bd4b22481b6e1d02d5706bb76d1cdda

### Notify maintainers

@gebner @Enzime 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5-zen1, NixOS, 23.11 (Tapir), 23.11.20230927.8a86b98`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `""`
 - nixpkgs: `not found`
```
:sweat_smile: I guess it says not found because i have no channels (i use flakes)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258442
