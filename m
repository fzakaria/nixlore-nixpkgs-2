From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] direvent, sbt-extras, uvcdynctrl: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 11:45:30 +0000
Message-ID: <601507.c7671592897@nixpkgs.nixlore.dev>
In-Reply-To: <601507@nixpkgs.nixlore.dev>
References: <601507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601507#issuecomment-7671592897
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601507`
Commit: [`b8d224257eca04c5a09b52f660f1ba7faf519ce1`](https://github.com/NixOS/nixpkgs/commit/b8d224257eca04c5a09b52f660f1ba7faf519ce1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8d224257eca04c5a09b52f660f1ba7faf519ce1..pull/601507/head))
Merge: [`bba04c9750067fc5e820fafff03fcf6e9633dff5`](https://github.com/NixOS/nixpkgs/commit/bba04c9750067fc5e820fafff03fcf6e9633dff5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49022967052/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c47kyfj72gy1xdjwwysli14fmram5ky2-sbt-extras-2026-05-04 \
  /nix/store/ppx887cp5wsw73glvr9vjwdfdd93waxb-direvent-5.5 \
  /nix/store/9pw7fw2dxdixm2hvh44b6855dbj7zj0b-uvcdynctrl-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4n6dh4vq4jvkrpy1hi74mrxmhrhjq4g3-uvcdynctrl-0.3.0 \
  /nix/store/afkhwpwwx6blvyvbkgdjjjhc0rcw0c04-direvent-5.5 \
  /nix/store/i0qinzpaak96qs7v3ga8v5a1s33yx75n-sbt-extras-2026-05-04
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f24vykgs9bmglzl3g9jpignfif7lp9na-sbt-extras-2026-05-04 \
  /nix/store/4cvll4hi0gnhnbl1qmss7hs8i8vhpk1h-direvent-5.5
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- direvent
- uvcdynctrl
- sbt-extras

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- direvent
- uvcdynctrl
- sbt-extras

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- direvent
- sbt-extras
