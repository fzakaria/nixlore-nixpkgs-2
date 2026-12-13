From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deheader, lilo, passage, terminal-colors: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 06:17:24 +0000
Message-ID: <601257.c7667316410@nixpkgs.nixlore.dev>
In-Reply-To: <601257@nixpkgs.nixlore.dev>
References: <601257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601257#issuecomment-7667316410
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601257`
Commit: [`490a5dc4d4a1f4bbf0cb3ace57b8a7077266bd52`](https://github.com/NixOS/nixpkgs/commit/490a5dc4d4a1f4bbf0cb3ace57b8a7077266bd52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/490a5dc4d4a1f4bbf0cb3ace57b8a7077266bd52..pull/601257/head))
Merge: [`0ad6dc81480328012df7a454cb14f230ec8aaac9`](https://github.com/NixOS/nixpkgs/commit/0ad6dc81480328012df7a454cb14f230ec8aaac9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48973664652/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jvqa9ad4mbk8r7lac8ahk16yv5axv3sr-passage-1.7.4a2 \
  /nix/store/vn0wz7sqq6b65vqr5lhwwd4m4xdyvk8b-lilo-24.2 \
  /nix/store/xi247nbq6lwb2kw35ky03i5xd94nqfcw-terminal-colors-3.0.2 \
  /nix/store/w6qhpmkav5mq4jssgasdahyrl6qg0jhq-deheader-1.11-man \
  /nix/store/0ml2pn4vp7k5h1bcc3zdkggzsxx68vl4-terminal-colors-3.0.2-man \
  /nix/store/zz44f4h8lbdk5mrskv9amzbr9lnvsq91-deheader-1.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5m0zqv6jdyzl8a0vdgphcxy95dycx8zf-terminal-colors-3.0.2 \
  /nix/store/vb5yr0la7vcmim8nkpll9acswv87518f-passage-1.7.4a2 \
  /nix/store/2vh4i8jzv0na9wb633j554llbhncgcyz-deheader-1.11-man \
  /nix/store/vxjz5qxpmlp7lffcvs3890dirqqs52z9-lilo-24.2 \
  /nix/store/p68kq2a0axg2i1vjkwmhh8al5m9arq2f-terminal-colors-3.0.2-man \
  /nix/store/1709bwgz52r5ws79ixrhl4qg38mqn4gm-deheader-1.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h3f1p2mmxz9rycrw31a1pf6066cwbm05-terminal-colors-3.0.2-man \
  /nix/store/njq3msh86p5lfkqabs9qnnk42bi003f9-terminal-colors-3.0.2 \
  /nix/store/8bknjj7ai9n4wxfli4vzkgsfpm7psjxv-passage-1.7.4a2
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- lilo
- terminal-colors
- deheader
- passage

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- lilo
- terminal-colors
- deheader
- passage

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- passage
- terminal-colors
