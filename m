From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python310Packages.twisted
Date: Tue, 12 Sep 2023 23:21:20 +0000
Message-ID: <254837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254837
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `python310Packages.twisted`

### Build log

```
building '/nix/store/ray2qcygjrg9d4npmbww94g8abca0bp2-11787.diff.drv'...

trying https://github.com/twisted/twisted/pull/11787.diff
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  4591    0  4591    0     0   5185      0 --:--:-- --:--:-- --:--:--  5185
error: hash mismatch in fixed-output derivation '/nix/store/ray2qcygjrg9d4npmbww94g8abca0bp2-11787.diff.drv':
         specified: sha256-bQgUmbvDa61Vg8p/o/ivfkOAHyj1lTgHkrRVEGLM9aU=
            got:    sha256-+n7JJKWc5bcNDA6tqhBx6XGYbEQFCgMoM3qRTPxZkYA=
error: 1 dependencies of derivation '/nix/store/7hxkq01h1s9llpzqjv4p2aadjw3bimh4-python3.10-twisted-22.10.0.drv' failed to build
```

### Additional context

Probably some commits were added to https://github.com/twisted/twisted/pull/11787, thereby invalidating the diff hash. Can you confirm the changes, or switch to more stable URL(s) for recommendable patches?

### Notify maintainers

@SuperSandro2000 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-82-generic, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254837
