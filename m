From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonrpclib-pelix: 1.2.0 -> 1.2.1
Date: Sun, 13 Dec 2026 21:14:10 +0000
Message-ID: <601805.c7680486711@nixpkgs.nixlore.dev>
In-Reply-To: <601805@nixpkgs.nixlore.dev>
References: <601805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601805#issuecomment-7680486711
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601805`
Commit: [`0c586e212db567fb2631be4e7857218d8c9fd446`](https://github.com/NixOS/nixpkgs/commit/0c586e212db567fb2631be4e7857218d8c9fd446) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0c586e212db567fb2631be4e7857218d8c9fd446..pull/601805/head))
Merge: [`e253b88792335d564a7cd56bbc116a14e72583ca`](https://github.com/NixOS/nixpkgs/commit/e253b88792335d564a7cd56bbc116a14e72583ca)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49163900769/attempts/1

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/snqqdlnk4w63xdm85vr32a3rks84hwms-python3.14-jsonrpclib-pelix-1.2.1-dist \
  /nix/store/vkb7flj3g67r55438d4mk6kvqfz5bcj0-electrum-grs-4.5.4 \
  /nix/store/051nllzlam0lid0vi44dvghqbd1qw1zi-electrum-4.8.4-dist \
  /nix/store/6yixd1q2cnb25029vmgijp8099kb4wl8-python3.14-jsonrpclib-pelix-1.2.1 \
  /nix/store/02vgzahwbcynmc1x463y8w35snblqkwy-python3.13-jsonrpclib-pelix-1.2.1 \
  /nix/store/3dnjkhhmrxii6xprjp880d40f0xn7bz8-electrum-grs-4.5.4-dist \
  /nix/store/gmmr363pi9hiyi5saj3az2z7nr1qfmhj-python3.13-jsonrpclib-pelix-1.2.1-dist \
  /nix/store/pyn86ki3bpdvxbg92my8gha2nd8g3dfh-electrum-4.8.4 \
  /nix/store/akq2ls4hf3yzj1a9yqgrgr2xq1ccvg35-electron-cash-4.4.6-dist \
  /nix/store/4kyzaqf5rz0xvs5fsmcyh7j4d1ki24z2-electron-cash-4.4.6
```
---
### `aarch64-linux`

  :x: 1 package failed to build:

- electrum-ltc

  :white_check_mark: 5 packages built:

- electron-cash
- electrum-grs
- python314Packages.jsonrpclib-pelix
- electrum
- python313Packages.jsonrpclib-pelix
