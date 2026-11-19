From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopuz: 0.14.0 -> 1.2.1
Date: Thu, 19 Nov 2026 21:15:13 +0000
Message-ID: <590474.c7022423536@nixpkgs.nixlore.dev>
In-Reply-To: <590474@nixpkgs.nixlore.dev>
References: <590474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590474#issuecomment-7022423536
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119211513.3dA_F5042HyPd7KacYbDIgzCeut-n1FYMiq1tH1HvOM@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ba6f2de`](https://github.com/Defelo/nixpkgs-review-gha/commit/ba6f2de8683b9bfbe57461a51fc78a82798ca1f8))

Command: `nixpkgs-review pr 590474`
Commit: [`83f9cedcf067354fbed0022118fd3db466d27787`](https://github.com/NixOS/nixpkgs/commit/83f9cedcf067354fbed0022118fd3db466d27787) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83f9cedcf067354fbed0022118fd3db466d27787..pull/590474/head))
Merge: [`cf8d4516f53f1856495d05d89a58cae44ff2a78d`](https://github.com/NixOS/nixpkgs/commit/cf8d4516f53f1856495d05d89a58cae44ff2a78d)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/44614249779/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/h4ckgb7pr523mvfrb71acqn6zdpkivbm-nixpkgs-manual-26.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/0pwnw2ycr7n7bh3y802wp6av3i8i9m36-nixpkgs-manual-26.11
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 1 package failed to build:

- kopuz
:white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:x: 1 package failed to build:

- kopuz
:white_check_mark: 1 package built:

- nixpkgs-manual
