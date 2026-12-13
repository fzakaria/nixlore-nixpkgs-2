From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libnvidia-container, restream, trino-cli, xtensor, xtl: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 04:50:37 +0000
Message-ID: <601249.c7666214530@nixpkgs.nixlore.dev>
In-Reply-To: <601249@nixpkgs.nixlore.dev>
References: <601249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601249#issuecomment-7666214530
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601249`
Commit: [`4eae6e79ea85dcabaf45e58562e2aeebb03425e1`](https://github.com/NixOS/nixpkgs/commit/4eae6e79ea85dcabaf45e58562e2aeebb03425e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4eae6e79ea85dcabaf45e58562e2aeebb03425e1..pull/601249/head))
Merge: [`ed51e6ae2654d8de184fcbc5936712fc980f12a0`](https://github.com/NixOS/nixpkgs/commit/ed51e6ae2654d8de184fcbc5936712fc980f12a0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48973066378/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yybg9dnn3zc6s8f0fk3mzr2zdsvc2zig-xtensor-0.27.2 \
  /nix/store/qckridc8vx4s15rb94p7r55qh2jc07sw-xtl-0.8.2 \
  /nix/store/f0wfqgnxvwlv3db5iry513zxshv0h63i-libnvidia-container-1.20.0 \
  /nix/store/0mjc84vs41x6dhq3h9mmkd24m9aqyiyd-xtensor-blas-0.23.0 \
  /nix/store/h3dvg2qlz190015l84214w3ka1jklx6s-restream-1.5.0 \
  /nix/store/bj071lqjyjlap4r8hjw5b2p3r3120fmg-xtensor-python-0.29.0 \
  /nix/store/hdb2458h2d7mj4rgr8999jiznvc9xzs5-xtensor-python-0.29.0 \
  /nix/store/fi6m2932sc9g427wr825cpgd38s3g9gq-trino-cli-476
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5sssgnbnmkp47q5xz7q08xida00qyc60-xtensor-python-0.29.0 \
  /nix/store/k2xgiis1qs5l2s3km35b2fjj4fcg6a8f-libnvidia-container-1.20.0 \
  /nix/store/jxkgbyzcmgsaas7x0zvn6b2im7jbmmkn-xtl-0.8.2 \
  /nix/store/zd4wds6imp3f331pxgigkmmlsqawq2hq-xtensor-blas-0.23.0 \
  /nix/store/0m50hqf9nrzyly3jg1jmfp9kc26c9cdf-xtensor-python-0.29.0 \
  /nix/store/i70p1qy11i8p7l49cvr79r3bh93dw299-trino-cli-476 \
  /nix/store/bjna42mv8jnp10w3qja8gpqcw4rgj29d-restream-1.5.0 \
  /nix/store/vp3qkq1r2nxjbsh8bzzf55cb7sgln4xl-xtensor-0.27.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/16rva729rfm03jkdzqq1h4csggxqj315-restream-1.5.0 \
  /nix/store/j2gqf9g5sgm6p8zmnif8xm275bh3vwhi-xtensor-python-0.29.0 \
  /nix/store/kmhr6qdsymlcdg3bbv2mqbwkkv471as4-xtensor-python-0.29.0 \
  /nix/store/qcp2avlm4n71qpx8ckb3ns5j2b0rx6wr-trino-cli-476 \
  /nix/store/qwvaynh1g9gkmd0b98hsqh0vf809p2nj-xtensor-blas-0.23.0 \
  /nix/store/wdwdw8adhq4i4idq1865szc05rcyd38y-xtl-0.8.2 \
  /nix/store/am3zc1wy7a0qsazwjphiq49039q1ka5f-xtensor-0.27.2
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- libnvidia-container
- python314Packages.xtensor-python
- python313Packages.xtensor-python
- xtensor
- xtensor-blas
- xtl
- trino-cli
- restream

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python314Packages.xtensor-python
- python313Packages.xtensor-python
- libnvidia-container
- xtensor
- xtensor-blas
- xtl
- trino-cli
- restream

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- python313Packages.xtensor-python
- python314Packages.xtensor-python
- restream
- trino-cli
- xtensor
- xtensor-blas
- xtl
