From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cgterm, discord-sh, tinystatus, ucblogo: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 06:41:54 +0000
Message-ID: <601264.c7667621431@nixpkgs.nixlore.dev>
In-Reply-To: <601264@nixpkgs.nixlore.dev>
References: <601264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601264#issuecomment-7667621431
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601264`
Commit: [`b66ac5a1598b1a44e2f60d765b1e919dc574f053`](https://github.com/NixOS/nixpkgs/commit/b66ac5a1598b1a44e2f60d765b1e919dc574f053) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b66ac5a1598b1a44e2f60d765b1e919dc574f053..pull/601264/head))
Merge: [`fadd1e5c15091f9af8fbfb66bb55fd7437e7764b`](https://github.com/NixOS/nixpkgs/commit/fadd1e5c15091f9af8fbfb66bb55fd7437e7764b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48973899097/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d1f1dpl9qand9kj63pwga2n0mgq2ywd6-cg-term-1.7b2 \
  /nix/store/d1jgpyck5lywp801gnxk183lrdn114ci-tinystatus-0-unstable-2025-03-27 \
  /nix/store/7ybj7r4jk6ii90ncxnh1lzivdy6v9imz-discord-sh-2.0.1 \
  /nix/store/bsbw1wzii0rm2df3kz6nm9vh3w9lzqpf-ucblogo-code-6.2.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kb22bsxlbnsmckamkkmn74d3qpdcbm77-ucblogo-code-6.2.5 \
  /nix/store/ny79i3hcfh5rx706w5yb96xvrqpy8xif-discord-sh-2.0.1 \
  /nix/store/as9pqg3r7hs2mzd5pxrgg2nk074z4730-tinystatus-0-unstable-2025-03-27 \
  /nix/store/93825p2g5717l16nzh1g9806853wvmla-cg-term-1.7b2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/34vgzhahg17razq9zb5374s5mbvlf9li-discord-sh-2.0.1 \
  /nix/store/a7si5zicgfwb4kdk5483jsgb9f94anfv-tinystatus-0-unstable-2025-03-27 \
  /nix/store/94bqf8i13givq20hdbsxzim5zr9zb15z-cg-term-1.7b2 \
  /nix/store/ychdz5l6ik4czavmpvcvg0gni0iqswa9-ucblogo-code-6.2.5
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- discord-sh
- tinystatus
- cgterm
- ucblogo

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- discord-sh
- tinystatus
- cgterm
- ucblogo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- cgterm
- discord-sh
- tinystatus
- ucblogo
