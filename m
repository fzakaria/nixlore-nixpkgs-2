From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lukesmithxyz-bible-kjv, pokemon-colorscripts-mac and 1 more: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 11:28:17 +0000
Message-ID: <601501.c7671359784@nixpkgs.nixlore.dev>
In-Reply-To: <601501@nixpkgs.nixlore.dev>
References: <601501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601501#issuecomment-7671359784
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601501`
Commit: [`2787aee0a46046cbd172f1c0135858801a2c130f`](https://github.com/NixOS/nixpkgs/commit/2787aee0a46046cbd172f1c0135858801a2c130f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2787aee0a46046cbd172f1c0135858801a2c130f..pull/601501/head))
Merge: [`47c0e5e9ca9fbc86e2f28f447f80529a29acd644`](https://github.com/NixOS/nixpkgs/commit/47c0e5e9ca9fbc86e2f28f447f80529a29acd644)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49022563127/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/080zdpn312napj70bcqhcv140xzm8v9r-lukesmithxyz-bible-kjv-0-unstable-2022-06-01 \
  /nix/store/snmxzj33vjnq27qvyi73mir32nfw48r5-polybar-pulseaudio-control-3.1.1 \
  /nix/store/mn0h1bk41qyp3ivcf1lgzccdiwyq147d-pokemon-colorscripts-mac-stable-2021-08-10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8ny8bjcfzprlkwayxxbngpnc25amng8k-polybar-pulseaudio-control-3.1.1 \
  /nix/store/rcv508090qdxkmkjm1d3zb2f7h2gpyhm-pokemon-colorscripts-mac-stable-2021-08-10 \
  /nix/store/nby332m3vqa09iqwcz8113a8fcfb6q9v-lukesmithxyz-bible-kjv-0-unstable-2022-06-01
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vyn0bn2zlmihg46s2birk3myygqxirm1-lukesmithxyz-bible-kjv-0-unstable-2022-06-01 \
  /nix/store/w1wz44ja1sl1bz6gg5fwic0j8a9c3xnx-pokemon-colorscripts-mac-stable-2021-08-10
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- pokemon-colorscripts-mac
- lukesmithxyz-bible-kjv
- polybar-pulseaudio-control

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- lukesmithxyz-bible-kjv
- pokemon-colorscripts-mac
- polybar-pulseaudio-control

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- lukesmithxyz-bible-kjv
- pokemon-colorscripts-mac
