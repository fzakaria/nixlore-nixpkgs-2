From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] liberation-circuit, msfpc, simbaplusplus and 1 more: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 04:51:05 +0000
Message-ID: <601253.c7666221002@nixpkgs.nixlore.dev>
In-Reply-To: <601253@nixpkgs.nixlore.dev>
References: <601253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601253#issuecomment-7666221002
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601253`
Commit: [`6ad266b3524f927ff75c9ae37680b9ea24f0b2c4`](https://github.com/NixOS/nixpkgs/commit/6ad266b3524f927ff75c9ae37680b9ea24f0b2c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6ad266b3524f927ff75c9ae37680b9ea24f0b2c4..pull/601253/head))
Merge: [`0e8d7c230d932a9606b0694f31025f000448eba8`](https://github.com/NixOS/nixpkgs/commit/0e8d7c230d932a9606b0694f31025f000448eba8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48973301230/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wbbwkk1d3vhbf6k9wpbpcdq6b2xg1x2q-msfpc-1.4.5 \
  /nix/store/231dvw3f8y7jj615p5a88h20w60ngbjk-simbaplusplus-0-unstable-2025-11-05 \
  /nix/store/r50srwjvpcbpyswj0pracmh2clflpp95-liberation-circuit-1.3-unstable-2022-01-02 \
  /nix/store/qi567vdlfy8fia2y55kdi0vmkmfh7dmc-linux-exploit-suggester-1.2-unstable-2026-03-20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/120q8y16i7fs2cb4hx8lvpig2y5lpkin-linux-exploit-suggester-1.2-unstable-2026-03-20 \
  /nix/store/m4v7klwkiaw6mphh885dpgnhaanxd1k6-simbaplusplus-0-unstable-2025-11-05 \
  /nix/store/fvkjyx1s62szm4x25p6x9ym0zxbnq4vv-msfpc-1.4.5 \
  /nix/store/m2njs97w79fwidln01m11y1pfmkg100j-liberation-circuit-1.3-unstable-2022-01-02
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/acwyscr1m0bv69k4zmklbdj36iyaf85j-msfpc-1.4.5 \
  /nix/store/d9lqhkh95kba69ayc4ggcpfk8mka1g4p-simbaplusplus-0-unstable-2025-11-05
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- linux-exploit-suggester
- simbaplusplus
- msfpc
- liberation-circuit

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- linux-exploit-suggester
- simbaplusplus
- msfpc
- liberation-circuit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- msfpc
- simbaplusplus
