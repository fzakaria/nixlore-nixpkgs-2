From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfr: 0.15.0 -> 0.15.1
Date: Sun, 13 Dec 2026 15:42:42 +0000
Message-ID: <601485.c7675237693@nixpkgs.nixlore.dev>
In-Reply-To: <601485@nixpkgs.nixlore.dev>
References: <601485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601485#issuecomment-7675237693
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 601485`
Commit: [`d5ba98d0d2e40d7cf3e4bba1ef995730eb7f54b5`](https://github.com/NixOS/nixpkgs/commit/d5ba98d0d2e40d7cf3e4bba1ef995730eb7f54b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d5ba98d0d2e40d7cf3e4bba1ef995730eb7f54b5..pull/601485/head))
Merge: [`7d38997ea27aeaa25bd49f2f1d22b5e6c54e379f`](https://github.com/NixOS/nixpkgs/commit/7d38997ea27aeaa25bd49f2f1d22b5e6c54e379f)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/49128096943/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/7n14zwpx9nr8s4salj3ddrlb5sgfcpj3-xfr-0.15.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/w96z4zdrnil38hpfmyzz2gw9lga69b9x-xfr-0.15.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- xfr

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- xfr

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
