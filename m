From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopuz: 0.14.0 -> 1.2.1
Date: Sun, 13 Dec 2026 22:02:01 +0000
Message-ID: <590474.c7681236787@nixpkgs.nixlore.dev>
In-Reply-To: <590474@nixpkgs.nixlore.dev>
References: <590474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590474#issuecomment-7681236787
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 590474`
Commit: [`7c231164204da6aec48f335b31d35b4ffaae7b07`](https://github.com/NixOS/nixpkgs/commit/7c231164204da6aec48f335b31d35b4ffaae7b07) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c231164204da6aec48f335b31d35b4ffaae7b07..pull/590474/head))
Merge: [`637138b21e364e07af20022a6f02b35eb6966df2`](https://github.com/NixOS/nixpkgs/commit/637138b21e364e07af20022a6f02b35eb6966df2)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/49165240437/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/nzvvxj4632m2ldk8da6ydr9plnnh6kf1-nixpkgs-manual-27.05 \
  /nix/store/w17dpaabkmgm701j9dmc0k7l70bkgi14-kopuz-1.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/c76zxqm73slrfbs6lgn4iqlms0yqpwhc-nixpkgs-manual-27.05 \
  /nix/store/cb7ig2h9v0arhjfdcclw1rd4zzx4vgyi-kopuz-1.2.1
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- nixpkgs-manual
- kopuz

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- nixpkgs-manual
- kopuz
