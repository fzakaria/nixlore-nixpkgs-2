From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] connectome-workbench, mni_autoreg, n3, niftyreg, niftyseg: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 21:56:15 +0000
Message-ID: <601193.c7660676941@nixpkgs.nixlore.dev>
In-Reply-To: <601193@nixpkgs.nixlore.dev>
References: <601193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601193#issuecomment-7660676941
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601193`
Commit: [`ea130bc80f99a03ec2561359cd636e82cd5d0d96`](https://github.com/NixOS/nixpkgs/commit/ea130bc80f99a03ec2561359cd636e82cd5d0d96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea130bc80f99a03ec2561359cd636e82cd5d0d96..pull/601193/head))
Merge: [`fe766a42d5a02ccae3077685084b2e4c4c13a4a3`](https://github.com/NixOS/nixpkgs/commit/fe766a42d5a02ccae3077685084b2e4c4c13a4a3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48956217260/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6dm55l8bg0jzi96ngydcwmhihkrjmcaf-niftyreg-2.1.1 \
  /nix/store/qhjn3k40i4p071bamzqq67ydwazrvwzd-connectome-workbench-2.1.0 \
  /nix/store/29nrq0xmaixnnm0rii8mhvnyg1fzasm2-N3-1.12.00-unstable-2023-01-19 \
  /nix/store/vlj816n77zn0n2h14mc24sf340jryklv-mni_autoreg-0.99.70-unstable-2024-10-04 \
  /nix/store/g82lciwfgsih0zqngbhlxvjnrhdw6hvw-niftyseg-1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/90ajbrh22bnawwkzz8h1gzwbixqrshxz-niftyseg-1.0 \
  /nix/store/8ympc53hvy8gj25n51ak62m9yrjplaph-mni_autoreg-0.99.70-unstable-2024-10-04 \
  /nix/store/xza3gvny6mf0fv742mipppj1wkl0lm0h-connectome-workbench-2.1.0 \
  /nix/store/l23cqpp5iqxq8d0kxpzn3mm0r0bm7zvm-N3-1.12.00-unstable-2023-01-19
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/krhmji53h8j3cqgfyj3fjrp9v1v7ibrr-mni_autoreg-0.99.70-unstable-2024-10-04 \
  /nix/store/2rz7nswhszzb2jhzcwyiv8w85mz2q1km-N3-1.12.00-unstable-2023-01-19
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- n3
- niftyreg
- niftyseg
- mni_autoreg
- connectome-workbench

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- n3
- niftyseg
- mni_autoreg
- connectome-workbench

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- mni_autoreg
- n3
