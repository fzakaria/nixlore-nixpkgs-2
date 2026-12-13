From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edgetx, jstest-gtk, s-tar: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 01:41:17 +0000
Message-ID: <601578.c7663803281@nixpkgs.nixlore.dev>
In-Reply-To: <601578@nixpkgs.nixlore.dev>
References: <601578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601578#issuecomment-7663803281
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601578`
Commit: [`1ff22f4143e1f0e3738d126b3c3b96f6fb6668f9`](https://github.com/NixOS/nixpkgs/commit/1ff22f4143e1f0e3738d126b3c3b96f6fb6668f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1ff22f4143e1f0e3738d126b3c3b96f6fb6668f9..pull/601578/head))
Merge: [`c7d97cc423438d462502e1758383044dccf0556e`](https://github.com/NixOS/nixpkgs/commit/c7d97cc423438d462502e1758383044dccf0556e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/49041670619/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4qw8cxsbqci0s84rylia0g4xykiw1pr2-edgetx-2.12.5 \
  /nix/store/ab60i61q1899ji8xdc9k3hp3b5rmrgd2-s-tar-1.6 \
  /nix/store/9zbph8631z36amk8hxxi4n8xh03i3cw4-jstest-gtk-0.1.1-unstable-2025-04-03
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l3nwb08jiss4wpnb1x03qd352nf14ixq-edgetx-2.12.5 \
  /nix/store/q34kkb09q5sii42iwmdal8y6irdyy0wn-jstest-gtk-0.1.1-unstable-2025-04-03
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- s-tar
- jstest-gtk
- edgetx

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- jstest-gtk
- edgetx
