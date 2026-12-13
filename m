From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin4: 9.19 -> 9.20
Date: Sun, 13 Dec 2026 16:02:37 +0000
Message-ID: <601350.c7675545406@nixpkgs.nixlore.dev>
In-Reply-To: <601350@nixpkgs.nixlore.dev>
References: <601350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601350#issuecomment-7675545406
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601350 --tests`
Commit: [`c1f8d7ac7009526f7cc7235c8d61c536c2bac550`](https://github.com/NixOS/nixpkgs/commit/c1f8d7ac7009526f7cc7235c8d61c536c2bac550) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c1f8d7ac7009526f7cc7235c8d61c536c2bac550..pull/601350/head))
Merge: [`3d6a174a8fa963141ed0d469545b8f061087506a`](https://github.com/NixOS/nixpkgs/commit/3d6a174a8fa963141ed0d469545b8f061087506a)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/49127837325/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/hxqc5dphcg2pcmnzha8zb1ylb9k1jz1w-pgadmin-9.20-dist \
  /nix/store/kjyrp3rw7g0arnyrwgc1wvh4sw5bn6ps-pgadmin-9.20-dist \
  /nix/store/mfb4sb8n04a52g1kw57a5llrjzxma99m-vm-test-run-pgadmin4 \
  /nix/store/1k5mmssqbbdgwgblc36kd8pp39c5jvf9-pgadmin-9.20 \
  /nix/store/459ci0lb12s63ng3s19hycgx7pq5r5h9-pgadmin-9.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/ff8j5r2w2yf5018941437axh18f0nrz0-pgadmin-9.20-dist \
  /nix/store/assvdbbqcmzznwnhj54c1lx9c1cism4l-pgadmin-9.20 \
  /nix/store/wbwnmgwvxbirkqq8yv9wz5qy24z47cmj-pgadmin-9.20-dist \
  /nix/store/32l2iy4yha991p6flc8r7shhq1iwqsxy-pgadmin-9.20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/kwwv5ih1sscbgz2lfh66h5w1r51yrqb8-pgadmin-9.20-dist \
  /nix/store/c8049czz3pgg8wkvd3yhkm871xbbndd3-pgadmin-9.20-dist \
  /nix/store/icm1d78asg736l5gpab08dymg8v0yasv-pgadmin-9.20 \
  /nix/store/gpk6kr40b03ha2m6xmba9xhmjkal019a-pgadmin-9.20
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- pgadmin4.tests.pgadmin4 (pgadmin4-desktopmode.tests.pgadmin4)
:white_check_mark: 2 packages built:

- pgadmin4-desktopmode
- pgadmin4

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- pgadmin4
- pgadmin4-desktopmode
:grey_question: 1 package not supported on this runner:

- pgadmin4.tests.pgadmin4 (pgadmin4-desktopmode.tests.pgadmin4)

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 2 packages built:

- pgadmin4
- pgadmin4-desktopmode
:grey_question: 1 package not supported on this runner:

- pgadmin4.tests.pgadmin4 (pgadmin4-desktopmode.tests.pgadmin4)
