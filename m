From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] byzanz, epic5, libbde: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 12:39:02 +0000
Message-ID: <601524.c7672338977@nixpkgs.nixlore.dev>
In-Reply-To: <601524@nixpkgs.nixlore.dev>
References: <601524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601524#issuecomment-7672338977
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601524`
Commit: [`931996a256fee6199d97ba1d2ecf15f34116283a`](https://github.com/NixOS/nixpkgs/commit/931996a256fee6199d97ba1d2ecf15f34116283a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/931996a256fee6199d97ba1d2ecf15f34116283a..pull/601524/head))
Merge: [`5252113093355f64c32a3972a3c2bcbcb438653c`](https://github.com/NixOS/nixpkgs/commit/5252113093355f64c32a3972a3c2bcbcb438653c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49023993607/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jryplr2rpli685w72xp32xp5spx46sfz-epic5-3.0.3 \
  /nix/store/1im5yr2vb8ixq4f5l736b2rs02kps4kf-libbde-20240502 \
  /nix/store/3avx5qry14i2m4zinhh2qjv205pqiizr-byzanz-0.2.1-unstable-2016-03-12 \
  /nix/store/mwlq0fv7szqryxpgq7vff5g0yn81smwk-yaxg-0-unstable-2018-05-03
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hb8xpz2fkjxk5arcgxcchz82lmnwzv6k-yaxg-0-unstable-2018-05-03 \
  /nix/store/0jwxf6qmff14sa9rdvzp4il88qlrycak-epic5-3.0.3 \
  /nix/store/jg1gh24wkw2dwii0rd89f1dg8sk8vypw-libbde-20240502 \
  /nix/store/g4370680zv8x4wjqkxmm4hssah9c9md8-byzanz-0.2.1-unstable-2016-03-12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cgql8b9p1xqba5lfv34caxpva33w1bl1-libbde-20240502 \
  /nix/store/i0laa9vhchmxn5ziw2m6vzml19cfc9rw-epic5-3.0.3
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- epic5
- libbde
- byzanz
- yaxg

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- libbde
- epic5
- byzanz
- yaxg

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- epic5
- libbde
