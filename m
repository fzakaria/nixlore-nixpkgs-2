From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dunst, emmet-language-server, omnisharp-roslyn and 1 more: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 08:59:43 +0000
Message-ID: <601294.c7669372476@nixpkgs.nixlore.dev>
In-Reply-To: <601294@nixpkgs.nixlore.dev>
References: <601294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601294#issuecomment-7669372476
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601294`
Commit: [`3a76e3129fd0d19f6d11f18d3121035a2c41de7e`](https://github.com/NixOS/nixpkgs/commit/3a76e3129fd0d19f6d11f18d3121035a2c41de7e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a76e3129fd0d19f6d11f18d3121035a2c41de7e..pull/601294/head))
Merge: [`755c2a870babf78f2ec17d7bd00dba054e666b90`](https://github.com/NixOS/nixpkgs/commit/755c2a870babf78f2ec17d7bd00dba054e666b90)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48980755718/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gsvfdd3bgysq99bascmxdjvj9aj85304-emmet-language-server-2.8.0 \
  /nix/store/mywx682nyaxbm78rbl5hi30xn53i6qff-omnisharp-roslyn-2.0.0 \
  /nix/store/bia64rk8ppl4fnnbrs1axcgx0ir2wy02-betterlockscreen-4.4.0 \
  /nix/store/3avdxbmql9fnm0c5yg2cczpxncxgdxmk-dunst-1.13.2 \
  /nix/store/bcm3x04dxws2fsvk7ki005r3kmbz363c-stylelint-lsp-2.0.1-unstable-2026-07-19 \
  /nix/store/c1c08ijhqlz4zy8g8wdwd099qwmi5m5v-dunst-1.13.2-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hx1i3z886vagqc91qkhd7bdpqf3lj83n-emmet-language-server-2.8.0 \
  /nix/store/9ailgi085c8v813yw96kv8k8bi2jidaf-betterlockscreen-4.4.0 \
  /nix/store/81lkbk1x5hm73vhirsqhpa2ka4lkz803-stylelint-lsp-2.0.1-unstable-2026-07-19 \
  /nix/store/kd7a32vvsgpxdiwbrv38rkfg74rlcd2g-dunst-1.13.2 \
  /nix/store/24j5a1r2ix876b92hgwr9hx8qvabsv8l-dunst-1.13.2-man \
  /nix/store/bwpszbb31svky16zf1qgdj6vlfc5fbd3-omnisharp-roslyn-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- emmet-language-server
- dunst
- betterlockscreen
- stylelint-lsp
- omnisharp-roslyn

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- emmet-language-server
- betterlockscreen
- dunst
- stylelint-lsp
- omnisharp-roslyn

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- emmet-language-server
- stylelint-lsp

  :grey_question: 1 package not supported on this runner:

- omnisharp-roslyn
