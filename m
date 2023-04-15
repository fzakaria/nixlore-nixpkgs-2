From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: diffoscope
Date: Sat, 15 Apr 2023 22:01:12 +0000
Message-ID: <226357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226357
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Try to rebuild with [my system configuration](https://github.com/notashelf/Nyx)
2. observe logs

### Build Logs
https://p.frzn.dev/1f2

### Additional context

According to nix-tree, the offending package is build-tools that is added by `diffoscope`. Building diffoscope, however, seems to be fine.

`libgcc_s.so.1 -> not found!`

### Notify maintainers

@hadilq seems to be the last person to touch it

### Metadata

```console
- system: `"x86_64-linux"`
 - host os: `Linux 6.2.10, NixOS, 23.05 (Stoat), 23.05.20230411.3fb8eed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - nixpkgs: `/nix/store/9lkm36ac7hfl7f9h2z9dj00mdh30mjhi-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226357
