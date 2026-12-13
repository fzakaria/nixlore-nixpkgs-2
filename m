From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lemon-graph, surelog, uhdm: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 09:32:00 +0000
Message-ID: <601300.c7669804700@nixpkgs.nixlore.dev>
In-Reply-To: <601300@nixpkgs.nixlore.dev>
References: <601300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601300#issuecomment-7669804700
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601300`
Commit: [`692866cdb2639ecbf735ce059a925968717f017b`](https://github.com/NixOS/nixpkgs/commit/692866cdb2639ecbf735ce059a925968717f017b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/692866cdb2639ecbf735ce059a925968717f017b..pull/601300/head))
Merge: [`22e2e9a3b9d34f51483cd84ca3172e6e1ddf99a1`](https://github.com/NixOS/nixpkgs/commit/22e2e9a3b9d34f51483cd84ca3172e6e1ddf99a1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48981118699/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/42cda144aalw3r9yahy73crx0f1vlw1x-librelane-3.0.17-dist \
  /nix/store/1v1wcc52gskfxkc9d0vbxa5mhr2hq48n-openroad-26Q4 \
  /nix/store/g7ghwl3rn4qkyms7bsy7k0iir4irryrn-surelog-1.87 \
  /nix/store/4k4cknipbh5hhzvkk7ll6kcmbdjyv0nc-librelane-3.0.17 \
  /nix/store/z68dvyabldflc49avkm09k92v3h0c0ib-coloquinte-0.4.3 \
  /nix/store/zy196zpgp4ya3yn5dcwvharbkrqazqrw-lemon-graph-1.3.1 \
  /nix/store/svx0frggyhcv872n7lsxyn73nyjl1kw9-openmvg-2.1 \
  /nix/store/phsq6hha9vpsgdpgqvjmchschgacjy6n-uhdm-1.87
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3lvixic3km1d971fvr3nbk1yd2wj8awj-librelane-3.0.17-dist \
  /nix/store/hdwk9chjwb6j86m7hwl8p1x5930jx817-surelog-1.87 \
  /nix/store/lnaj6351hgi73mph4d7qh7hxw5phxl7f-openmvg-2.1 \
  /nix/store/jp3yvbhj7lx8xp9kzxrla151jwyi43wb-lemon-graph-1.3.1 \
  /nix/store/sgaizs4yfia653sp4mm70ycas0rm9asm-coloquinte-0.4.3 \
  /nix/store/fmmgriv4c6qwvyi70qb0b385zdhnkyfl-librelane-3.0.17 \
  /nix/store/qnyn52c7zy54w8x8zm71b0x6mc7crpsk-uhdm-1.87 \
  /nix/store/bs339l5y222jrk0brc23j0s1g0pib3ma-openroad-26Q4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p6fbb244zwfy93dvdgqwa5hiqa56pagv-lemon-graph-1.3.1
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- lemon-graph
- coloquinte
- openmvg
- surelog
- uhdm
- openroad
- librelane

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- lemon-graph
- coloquinte
- openmvg
- surelog
- uhdm
- openroad
- librelane

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- lemon-graph
- openmvg
- surelog
- uhdm

  :grey_question: 2 packages not supported on this runner:

- librelane
- openroad
