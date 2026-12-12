From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authz0, cryptoscan, gobuster, ipinfo, jsonwatch: enable structuredAttrs
Date: Sat, 12 Dec 2026 20:33:32 +0000
Message-ID: <601100.c7659359898@nixpkgs.nixlore.dev>
In-Reply-To: <601100@nixpkgs.nixlore.dev>
References: <601100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601100#issuecomment-7659359898
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601100`
Commit: [`6bf703d15f61e0a18b005a12d93028241b60b33a`](https://github.com/NixOS/nixpkgs/commit/6bf703d15f61e0a18b005a12d93028241b60b33a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6bf703d15f61e0a18b005a12d93028241b60b33a..pull/601100/head))
Merge: [`a45fc0be256c9d5ba3e9220f4197613e1fbce043`](https://github.com/NixOS/nixpkgs/commit/a45fc0be256c9d5ba3e9220f4197613e1fbce043)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48956098030/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/af4pcdcsxwmys9hdn5wmzdh61z8l30cq-ipinfo-3.3.4 \
  /nix/store/8akx9q85bgry01k974gial7izsfmfi9y-jsonwatch-0.11.0 \
  /nix/store/9hm1ljp2r2ivr4myabzlm855p5q282gc-burstui-3.1.0-unstable-2026-05-11 \
  /nix/store/vpvi0xdy5a6in4d02v7523mr35r2pl3w-cryptoscan-1.5.0 \
  /nix/store/a3zjfrckhs1jlwy28kkcp1qx9r7qbz84-authz0-1.1.2 \
  /nix/store/7n1r9b4vb2m3ygb33yly2ahbdl8fy739-gobuster-3.8.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gzz9jgbf5c2zpvpyxwim5b1p4szn9ggi-jsonwatch-0.11.0 \
  /nix/store/b7liv7z5qkrdsbbg5znhjlk2cp8jmw4r-ipinfo-3.3.4 \
  /nix/store/2mhg64s2mw01f945sf6nax7alv18qazi-authz0-1.1.2 \
  /nix/store/5fcqw0v4l5ds0inf3ll4drzwr4pk2y1f-gobuster-3.8.2 \
  /nix/store/8ifa6bqgfqhn700n75vw0kjlr19fh4ib-cryptoscan-1.5.0 \
  /nix/store/iqf5dpj9fzngxqpygn20j8r6hv07q28r-burstui-3.1.0-unstable-2026-05-11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/06m91mfi5msdg521wg0kdhz920y3qbk5-gobuster-3.8.2 \
  /nix/store/3xdm3vdkmxl97272vwvh54mjd7cfrmpw-authz0-1.1.2 \
  /nix/store/9wwy0lmvcc0928mzdpww1lx3qkkl80v9-ipinfo-3.3.4 \
  /nix/store/v6drskig7cprr43mn0cc3gchywzp01c8-cryptoscan-1.5.0 \
  /nix/store/gf2fphq66zqlz7hw64fip94fqxi2isx0-jsonwatch-0.11.0 \
  /nix/store/mm0md2cydyk6wxgmxrs30ap2rbjnfcr9-burstui-3.1.0-unstable-2026-05-11
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- cryptoscan
- gobuster
- ipinfo
- jsonwatch
- burstui
- authz0

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- cryptoscan
- gobuster
- ipinfo
- jsonwatch
- authz0
- burstui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- authz0
- burstui
- cryptoscan
- gobuster
- ipinfo
- jsonwatch
