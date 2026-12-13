From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwdiff, footage, licensedigger, memorado, shopify-cli: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 07:23:41 +0000
Message-ID: <601265.c7668140609@nixpkgs.nixlore.dev>
In-Reply-To: <601265@nixpkgs.nixlore.dev>
References: <601265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601265#issuecomment-7668140609
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601265`
Commit: [`e69e56ff141a9a87a151a35e2837e8d95d7007c9`](https://github.com/NixOS/nixpkgs/commit/e69e56ff141a9a87a151a35e2837e8d95d7007c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e69e56ff141a9a87a151a35e2837e8d95d7007c9..pull/601265/head))
Merge: [`c50b79a092e7a6d2146ef7b0d5aee4d42c4e726e`](https://github.com/NixOS/nixpkgs/commit/c50b79a092e7a6d2146ef7b0d5aee4d42c4e726e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48974017768/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3xj6mi2fa8jx05rwp3d955ypx63l9nbk-shopify-5.0.1 \
  /nix/store/x9xnfqrg2b2ncq7h3jz5gnm14rn5aisr-memorado-0.7 \
  /nix/store/ssg6qdsssgwzw0ky1fz03i8n4p7wvjkl-dwdiff-2.1.4 \
  /nix/store/49w3w5svrg4zzxdyc0ndb1gsp1vjqn2q-licensedigger-0-unstable-2025-08-19 \
  /nix/store/h3d5533x5h43h1h6nkivbhrfrsfz45ws-footage-1.3.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h14kh99z835fpc4pq6zy541h1p5agwip-dwdiff-2.1.4 \
  /nix/store/r5cgyiv1mrw0nxsgdq0h1fm27vvdlkzm-licensedigger-0-unstable-2025-08-19 \
  /nix/store/lddxy1c075gy5pqf0pgag6fmlwjvmkz3-footage-1.3.2 \
  /nix/store/p6cqxy88rqa9khkdpii0v3zll9cyhkl9-memorado-0.7 \
  /nix/store/a0iyi8gibxf3vw1a7cr94fx32ah4bhhb-shopify-5.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/da24zw74kiidbwa72dc6xyl6m2sx609n-shopify-5.0.1 \
  /nix/store/byb5xh043mdwf3yy11r3b345vv4x083s-dwdiff-2.1.4 \
  /nix/store/0v83z254hkxl36f0qsjd2557wldlzymw-memorado-0.7 \
  /nix/store/nj1hn4dld6mr9i8n7yylq864ljhk70q3-licensedigger-0-unstable-2025-08-19
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- dwdiff
- licensedigger
- shopify-cli
- footage
- memorado

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- dwdiff
- licensedigger
- shopify-cli
- memorado
- footage

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- dwdiff
- licensedigger
- memorado
- shopify-cli
