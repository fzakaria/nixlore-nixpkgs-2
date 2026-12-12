From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] bicon, colormake, geteltorito, lifelines and 6 more: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 23:45:44 +0000
Message-ID: <601199.c7662233143@nixpkgs.nixlore.dev>
In-Reply-To: <601199@nixpkgs.nixlore.dev>
References: <601199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601199#issuecomment-7662233143
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601199`
Commit: [`689c92a407a42bd89aa2d387cae9a84ce15a90e5`](https://github.com/NixOS/nixpkgs/commit/689c92a407a42bd89aa2d387cae9a84ce15a90e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/689c92a407a42bd89aa2d387cae9a84ce15a90e5..pull/601199/head))
Merge: [`93c05e060c59a73ac427041186393acf67c26fcc`](https://github.com/NixOS/nixpkgs/commit/93c05e060c59a73ac427041186393acf67c26fcc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48956684193/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/64l8bfhx6nbkk448pcc1zpjw5n4cwjlc-colormake-2.1.0 \
  /nix/store/3l6q0mnw71hf35bkiqpzadvkxiqqn65s-smokeping-2.9.0 \
  /nix/store/xvzv4c2cz1s2q086llynrqs6p8jlrwpw-bicon-0.5-unstable-2024-01-31 \
  /nix/store/hhzyrps2czsahkf96hpizlrwi9dxscla-perf-tools-unstable-2017-12-19 \
  /nix/store/zaybsn9px3czx7zajbf1vaxmrbcb0jm2-signing-party-2.12 \
  /nix/store/m7iz2vis8ynic3pfykrnxs5jghmfanlh-geteltorito-0.6 \
  /nix/store/ajmh57w701zp9f9c78dbc1n0qdwjw7l1-lifelines-0-unstable-2025-01-05 \
  /nix/store/q79ch0kpp8gmm7bvavx9hprrgv8wl29n-urn-0.7.2 \
  /nix/store/mipdvxsgma2gkvaak5mqqlv41zlxw1j7-sslmate-1.10.0 \
  /nix/store/q9xh6mf8v4fqvsf2898fm3m6rpvg1dph-pkgdiff-1.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5ll1ivyyjnjmv8652v4jnyfd5xvfd1vi-lifelines-0-unstable-2025-01-05 \
  /nix/store/iqym5w156nzg1mmcr8yr9biyb90y0rhf-pkgdiff-1.8 \
  /nix/store/nrl0dzdvnrp7jx2pr7qz6z2v3ssmpcwy-perf-tools-unstable-2017-12-19 \
  /nix/store/d0kjqq4yvn024b6a10ip43j3x7ngdnvi-geteltorito-0.6 \
  /nix/store/lrbnvqcgacrr7gj1p5f0raskl1aijb7a-smokeping-2.9.0 \
  /nix/store/4g14ix3plmjdfcpp286wk480d15n0iks-sslmate-1.10.0 \
  /nix/store/zgr7zbyf33fp24himjn0nvqb0mkkj53x-bicon-0.5-unstable-2024-01-31 \
  /nix/store/qgradcbxjqap7fcqhbf307m141yj3qfk-colormake-2.1.0 \
  /nix/store/7528sjcnzx9xra9pias7ylpz7zwbq2hr-signing-party-2.12 \
  /nix/store/1hl27sdc7sbydx122y51z15apbxr8426-urn-0.7.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w9c54j39k574v5q88rhqc6n38bgbvsnd-smokeping-2.9.0 \
  /nix/store/x0q0ay3xsbjcmcwr7fmfnlbjakq4fakg-sslmate-1.10.0 \
  /nix/store/p84n45i60jbd58gd0vkq0zyq4wpzl7x9-urn-0.7.2 \
  /nix/store/vd0zdzg0hzd9xbvdan55d09kbayic4z4-colormake-2.1.0 \
  /nix/store/jsx2p0b9nazyj6cvw2k8wsqgi40s5y6k-geteltorito-0.6 \
  /nix/store/zm67j2xhvnbj97m1iwd0zj6pxw42rclz-pkgdiff-1.8
```
---
### `x86_64-linux`

  :white_check_mark: 10 packages built:

- colormake
- lifelines
- perf-tools
- pkgdiff
- bicon
- geteltorito
- sslmate
- urn
- signing-party
- smokeping

---
### `aarch64-linux`

  :white_check_mark: 10 packages built:

- colormake
- lifelines
- perf-tools
- pkgdiff
- bicon
- geteltorito
- sslmate
- urn
- smokeping
- signing-party

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- colormake
- geteltorito
- pkgdiff
- smokeping
- sslmate
- urn
