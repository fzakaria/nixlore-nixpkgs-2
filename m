From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] pgadmin4: 9.19 -> 9.20
Date: Sun, 13 Dec 2026 17:44:32 +0000
Message-ID: <601913.c7677127061@nixpkgs.nixlore.dev>
In-Reply-To: <601913@nixpkgs.nixlore.dev>
References: <601913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601913#issuecomment-7677127061
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601913 --tests`
Commit: [`0a0f0a94d61acecea4c269576245b5b4112c297d`](https://github.com/NixOS/nixpkgs/commit/0a0f0a94d61acecea4c269576245b5b4112c297d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a0f0a94d61acecea4c269576245b5b4112c297d..pull/601913/head))
Merge: [`aff5948fe4e44a6cd423e7035de1f55b4b7f8692`](https://github.com/NixOS/nixpkgs/commit/aff5948fe4e44a6cd423e7035de1f55b4b7f8692)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/49138847145/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/kxqac1b4iq86qyjnidywgxl0dbm4ls0m-pgadmin-9.20-dist \
  /nix/store/j8zajd38cprnzgi4bl7k5bvnk8gf38mh-pgadmin-9.20-dist \
  /nix/store/bz8j464nrrlbhk7fzn0zkvf3y2kyj2ls-vm-test-run-pgadmin4 \
  /nix/store/h3prz8g5yz0vwjbas31mwvq2fidwnka2-pgadmin-9.20 \
  /nix/store/ylhlx5cgahidbd9di20vww87w4iz9ydn-pgadmin-9.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/2rdd1pnvsrmb9bbzlf52pv5ggwyw90fb-pgadmin-9.20-dist \
  /nix/store/p42mf17gd7c0i5qrg93q4bpm7dp4nyj7-pgadmin-9.20 \
  /nix/store/cvjyn4kxybv44crgbpzm7kiw56m2qf2g-pgadmin-9.20-dist \
  /nix/store/a1jyjdj2c8ncgxy0cwpr718mx3rjs3zi-pgadmin-9.20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/9nbwv642d14inj48i3w8nxsjh7dfimg4-pgadmin-9.20-dist \
  /nix/store/hmc3i9ifha55qfl40hca9v371r4lx5q0-pgadmin-9.20-dist \
  /nix/store/n2skkrjmxm6mn0ysk34l935678hmmw7w-pgadmin-9.20 \
  /nix/store/6b48s3aydnqpcm26d0ip4yhh4mldi5kv-pgadmin-9.20
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- pgadmin4.tests.pgadmin4 (pgadmin4-desktopmode.tests.pgadmin4)
:white_check_mark: 2 packages built:

- pgadmin4
- pgadmin4-desktopmode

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
