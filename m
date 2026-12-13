From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] guile_1_8, guile_2_0, guile_2_2: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 09:33:31 +0000
Message-ID: <601296.c7669824920@nixpkgs.nixlore.dev>
In-Reply-To: <601296@nixpkgs.nixlore.dev>
References: <601296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601296#issuecomment-7669824920
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601296`
Commit: [`347b9de7e3c619ce8d43bfe5aa1e57d9bb3158a7`](https://github.com/NixOS/nixpkgs/commit/347b9de7e3c619ce8d43bfe5aa1e57d9bb3158a7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/347b9de7e3c619ce8d43bfe5aa1e57d9bb3158a7..pull/601296/head))
Merge: [`bb0a0203ffc300734bd2aef964b5812dd8648c56`](https://github.com/NixOS/nixpkgs/commit/bb0a0203ffc300734bd2aef964b5812dd8648c56)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48980997370/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ldbjnn5ps2k98flnwyvywja9nf05c83f-guile-2.0.13-info \
  /nix/store/rvg06icw9f3mx9mkslsy45jkn11qb9ff-guile-2.0.13 \
  /nix/store/jilvwkzidhbag1pszqmnm1asigyhjwx8-texmacs-2.1.5 \
  /nix/store/akvq6n90x155fxkhsw9s11vlwiyzkmh2-guile-1.8.8-info \
  /nix/store/5q1ky5j6awn2z833jkbij21lcjgp5j02-guile-1.8.8-dev \
  /nix/store/0g1x1x70z7wmcykm5qh646z2gc3nxhnq-guile-2.2.7 \
  /nix/store/jgbinph18nz4vgs0jd9nw78fwggxdjlv-guile-2.2.7-dev \
  /nix/store/x3q7g0hf6v2bsf6bzsg95r1f2lpbqms1-guile-2.2.7-info \
  /nix/store/g99i6kc3jcd5zp2xyz9byki3k553298g-guile-2.0.13-dev \
  /nix/store/j899avr60mqswayn53rygp000yq143nh-guile-1.8.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rg5h66hz90mpjq3vhqrqlp9vs15pbvn8-guile-2.0.13-info \
  /nix/store/kh6cifrlvff7l3amm3xcz1q90j7186y5-guile-1.8.8-info \
  /nix/store/2xj0rkpis6g93fh8ygcjdz8pwpx1w2ka-guile-2.2.7 \
  /nix/store/qx5yg2k3sv04pn2sbrnmf4xkdryryznn-guile-2.0.13-dev \
  /nix/store/hk8bcm1i7xh1y8q73bc585q69yhjrc8w-texmacs-2.1.5 \
  /nix/store/702f5z5p1f6cwpg591qbcxjg4qxsmg90-guile-1.8.8-dev \
  /nix/store/sh6hj8y9k6dqzpsi1c1h0qawgp8jgrli-guile-2.2.7-dev \
  /nix/store/cxfxq5mwdc5ra1xap96mnv5mcrr28w8v-guile-1.8.8 \
  /nix/store/7rzdrjbj4fvv1wrrhfshxv25jfmd3wy3-guile-2.2.7-info \
  /nix/store/2vix9a8s6k9ywgdq6xhl04hiygffynqi-guile-2.0.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3jm6bbd265wpswcgnklb9yf64jijwk6b-guile-2.2.7 \
  /nix/store/518q5p56n8bqm5fw3hkmp0dhb6ql8xf3-guile-2.2.7-info \
  /nix/store/hnhjls63c4q7chcajcd16vskdfhac0y3-guile-1.8.8-dev \
  /nix/store/dlb35f6b8dzpb06fir0pfamnyq6yva6z-guile-2.0.13-info \
  /nix/store/cqf7idnxbmxl2vxgrl16nbx8ji37ssjn-guile-2.2.7-dev \
  /nix/store/n7fybaq1k5i36gr4rs9lz9hl56kbd30v-guile-2.0.13 \
  /nix/store/x8j5d2vd9alp8rzx9hj36rn6k4yjh5kb-guile-2.0.13-dev \
  /nix/store/i7vy8fip6ib9r8nfwm141kj6n6ddcbib-guile-1.8.8 \
  /nix/store/bsmc5nl0cajydlgx8lbhvjjxsqy9dyay-guile-1.8.8-info \
  /nix/store/v719f8y9yzldrz5ibys1fwvwxq6sgfgi-texmacs-2.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- guile_2_0
- guile_2_2
- guile_1_8
- texmacs

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- guile_1_8
- guile_2_2
- guile_2_0
- texmacs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- guile_1_8
- guile_2_0
- guile_2_2
- texmacs
