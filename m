From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dar, mydumper, nifi: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 12:39:04 +0000
Message-ID: <601522.c7672339573@nixpkgs.nixlore.dev>
In-Reply-To: <601522@nixpkgs.nixlore.dev>
References: <601522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601522#issuecomment-7672339573
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601522`
Commit: [`9043a0849b3b9a417c86d75cfccdfd917abb51f5`](https://github.com/NixOS/nixpkgs/commit/9043a0849b3b9a417c86d75cfccdfd917abb51f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9043a0849b3b9a417c86d75cfccdfd917abb51f5..pull/601522/head))
Merge: [`e8444c663f31d17e16a4b5e00bb39e5bf3a6aaa4`](https://github.com/NixOS/nixpkgs/commit/e8444c663f31d17e16a4b5e00bb39e5bf3a6aaa4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49023868905/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dby767lvdq82hzpb4qr784589fd4mnph-mydumper-1.0.3-1-doc \
  /nix/store/bc3iqkbppihbbalk9kc7bs4hasglw14k-nifi-1.28.1 \
  /nix/store/8h4lj8n9sydwbawk56pkrlk1l8cwxmkw-mydumper-1.0.3-1-man \
  /nix/store/1s2hnrsara6z7rsym26c1qjzvgrpcry5-mydumper-1.0.3-1 \
  /nix/store/ahwslny2nf6fc28xk9m98zgsqzk5rvlx-dar-2.8.6-dev \
  /nix/store/gx7a6545pcjr70mkj2hzrz7jxzaxpzl1-dar-2.8.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lz3svn291zq2sfwm3xnh3fydwjx4mbkc-dar-2.8.6-dev \
  /nix/store/ndk0m5xf14drk8vnz17fg2d19qzncyqv-dar-2.8.6 \
  /nix/store/maq81g8zgfs8p5jx5lskyiq475q745nq-mydumper-1.0.3-1-man \
  /nix/store/x9yl80vdr28gddzafhzycfw5yyasf06g-mydumper-1.0.3-1-doc \
  /nix/store/zw7ff4pyzajy1pj9ywg2kbw73bm35wjz-mydumper-1.0.3-1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yjmhg5kgs74g43cdpb41aqk9rx2plz9s-dar-2.8.6-dev \
  /nix/store/z1cj2vvgyd0xssrsl1h12k9fvim1xnhq-mydumper-1.0.3-1-doc \
  /nix/store/v2wqk6sd91rnd7avvc2jla12svmaa69s-dar-2.8.6 \
  /nix/store/r48qr2a9kfv4nh1p0xjdf4bgrjsa183n-mydumper-1.0.3-1-man \
  /nix/store/lvivz533yg8rg473y0hs259y3bfs947b-mydumper-1.0.3-1
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- dar
- mydumper
- nifi

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- mydumper
- dar

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- dar
- mydumper
