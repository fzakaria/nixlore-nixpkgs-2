From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.simple-salesforce: 1.12.10 -> 1.12.12
Date: Sun, 22 Nov 2026 20:02:04 +0000
Message-ID: <591799.c7084886607@nixpkgs.nixlore.dev>
In-Reply-To: <591799@nixpkgs.nixlore.dev>
References: <591799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591799#issuecomment-7084886607
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122200204.QUf451SZOsulhAmQMbaUs503ElYV5jiJnJHVyFYpefE@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591799`
Commit: [`a6b1494709cd9ca2aa8adc689d07c58c957302b5`](https://github.com/NixOS/nixpkgs/commit/a6b1494709cd9ca2aa8adc689d07c58c957302b5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6b1494709cd9ca2aa8adc689d07c58c957302b5..pull/591799/head))
Merge: [`f88130456844d1e60d36471a94c0e59a95f6273e`](https://github.com/NixOS/nixpkgs/commit/f88130456844d1e60d36471a94c0e59a95f6273e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45063321142/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8fb930as4kfkcii9qhqhql5waf7xgfkd-python3.13-simple-salesforce-1.12.11 \
  /nix/store/n8503kx6ax0simahp7ld9qqgvzna1g03-python3.14-simple-salesforce-1.12.11 \
  /nix/store/pmx0gis1am5m1s6jyi4hjqwdlmqs82jx-python3.14-simple-salesforce-1.12.11-dist \
  /nix/store/a06zwc2nxh821j000ihmqpvs645pkcsp-python3.13-simple-salesforce-1.12.11-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3yrcd6f56sfaz1ilbwmdggawp0xl069f-python3.13-simple-salesforce-1.12.11-dist \
  /nix/store/82qwb4fgx079g3kyipvrk8jvc4jnjk5q-python3.14-simple-salesforce-1.12.11-dist \
  /nix/store/v675yx2p9a63kqcml43h0dnw5rq5xcaz-python3.13-simple-salesforce-1.12.11 \
  /nix/store/ag9rhmq94j4lqrj6di9r23grpg9i7aav-python3.14-simple-salesforce-1.12.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qhb2i43y80x86qy9p544gflx9p99dakv-python3.14-simple-salesforce-1.12.11-dist \
  /nix/store/8v3r3mr730a3nf5097aspcyl77r4yp54-python3.14-simple-salesforce-1.12.11 \
  /nix/store/r6ryvi2css44azljlyv207l7dg2rf0vi-python3.13-simple-salesforce-1.12.11-dist \
  /nix/store/7dbhlwi216z1x3h09xmblx0b224lsx2d-python3.13-simple-salesforce-1.12.11
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.simple-salesforce
- python313Packages.simple-salesforce

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.simple-salesforce
- python313Packages.simple-salesforce

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.simple-salesforce
- python314Packages.simple-salesforce
