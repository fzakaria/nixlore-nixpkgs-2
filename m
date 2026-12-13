From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ma, notemap, redo-sh: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 08:41:28 +0000
Message-ID: <601286.c7669131121@nixpkgs.nixlore.dev>
In-Reply-To: <601286@nixpkgs.nixlore.dev>
References: <601286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601286#issuecomment-7669131121
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601286`
Commit: [`1adc4fdf176821b6138c97c54839abbecd05f7e1`](https://github.com/NixOS/nixpkgs/commit/1adc4fdf176821b6138c97c54839abbecd05f7e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1adc4fdf176821b6138c97c54839abbecd05f7e1..pull/601286/head))
Merge: [`bfc4bf2612221fef5fef5a3a9d1b676f86e995cc`](https://github.com/NixOS/nixpkgs/commit/bfc4bf2612221fef5fef5a3a9d1b676f86e995cc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48980516428/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gjc1p0pwvmlgjqmqww54s46cjxwz2pfp-notemap-1.3 \
  /nix/store/ag6vr30j5ik4fxbpk4kqmsvj538ik7np-ma-13 \
  /nix/store/2bw887iv65l2izf1qgplhnw9vf3q4rn8-redo-sh-4.0.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/254srxf27b8lin8581i7fydayvl2sivg-notemap-1.3 \
  /nix/store/0c6p8dp81a3znprl5a9bdav6hy2a2x8p-ma-13 \
  /nix/store/d8v3xxkb6dw29sl5vsagxdh7v4b545mg-redo-sh-4.0.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/53hicysyp540ywxwmcmql6sfv42l5gs7-ma-13 \
  /nix/store/sabmfwgk62fxq8cl87950zp53325bhwi-redo-sh-4.0.7 \
  /nix/store/mxs3b08zwx12zs1zvx7nwbmyq4da02hd-notemap-1.3
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- redo-sh
- notemap
- ma

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- redo-sh
- notemap
- ma

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- ma
- notemap
- redo-sh
