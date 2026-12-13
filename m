From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] contour, lemonbar, lemonbar-xft: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 13:22:56 +0000
Message-ID: <601574.c7673078111@nixpkgs.nixlore.dev>
In-Reply-To: <601574@nixpkgs.nixlore.dev>
References: <601574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601574#issuecomment-7673078111
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601574`
Commit: [`31a00be5e25510e2b8e094ebba5fec770d697176`](https://github.com/NixOS/nixpkgs/commit/31a00be5e25510e2b8e094ebba5fec770d697176) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31a00be5e25510e2b8e094ebba5fec770d697176..pull/601574/head))
Merge: [`c432e7323602868bce83640c6722db43e8893e06`](https://github.com/NixOS/nixpkgs/commit/c432e7323602868bce83640c6722db43e8893e06)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49041434403/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1f99fkis1znd7nb14fdw8liskvia4rfc-lemonbar-xft-2.0-unstable-2020-09-09 \
  /nix/store/5qk83wh00nxwnyaksidfl3b1wv2czspa-contour-0.8.0.9335 \
  /nix/store/alhrm2v95lnjs9l2m4hnbh2g2y47ja2l-lemonbar-1.5 \
  /nix/store/ary689sc6dkm2pisav90c0avxdbf26ak-contour-0.8.0.9335-terminfo
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qzv37kl8zqv8l8my70h4sgvi1m4lhzga-lemonbar-1.5 \
  /nix/store/kz80jr4y5r6ilndjspq1x8ymyv3v31p9-lemonbar-xft-2.0-unstable-2020-09-09 \
  /nix/store/09f0h97icxbjylszkl6pimp7j1j4fffk-contour-0.8.0.9335 \
  /nix/store/79fw48cn878y2vb654251wx4xnyx132x-contour-0.8.0.9335-terminfo
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xkwb5793vbz2jdrsr3v6pi5zshjbkamb-contour-0.8.0.9335 \
  /nix/store/xnwcw16si8crmx4zabjcjj785fznli95-contour-0.8.0.9335-terminfo
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- lemonbar
- lemonbar-xft
- contour

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- lemonbar
- lemonbar-xft
- contour

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- contour
