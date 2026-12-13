From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flaci, kabeljau: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 15:04:54 +0000
Message-ID: <601790.c7674651153@nixpkgs.nixlore.dev>
In-Reply-To: <601790@nixpkgs.nixlore.dev>
References: <601790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601790#issuecomment-7674651153
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601790`
Commit: [`ea92eca67365ae45ec9f799cf2756080d4c69d3e`](https://github.com/NixOS/nixpkgs/commit/ea92eca67365ae45ec9f799cf2756080d4c69d3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea92eca67365ae45ec9f799cf2756080d4c69d3e..pull/601790/head))
Merge: [`05aeefae4d2933de8e98ee2ff367a7e01e036cb3`](https://github.com/NixOS/nixpkgs/commit/05aeefae4d2933de8e98ee2ff367a7e01e036cb3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49123664858/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6gz0n5mmk52rm64wj9b5a0g7ib5x6daj-flaci-0-unstable-2024-12-10 \
  /nix/store/wh0qzrn0hjh976q43xkjqs3g6idbr1m1-kabeljau-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/623rmmbaxy7s0g4izsjwqcxz5qsc67vg-kabeljau-2.1.0 \
  /nix/store/n9slpidjyjx9ak1x23l42fsilybbbyqd-flaci-0-unstable-2024-12-10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1gi4m5xmsw9ax7zbhs153qz1kz8hsr5v-flaci-0-unstable-2024-12-10 \
  /nix/store/x2f4sv2s638d1q8qa0ais6a5hsfll282-kabeljau-2.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kabeljau
- flaci

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- kabeljau
- flaci

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- flaci
- kabeljau
