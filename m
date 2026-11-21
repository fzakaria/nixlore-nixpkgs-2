From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopuz: 0.14.0 -> 1.2.1
Date: Sat, 21 Nov 2026 20:21:09 +0000
Message-ID: <590474.c7068689673@nixpkgs.nixlore.dev>
In-Reply-To: <590474@nixpkgs.nixlore.dev>
References: <590474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590474#issuecomment-7068689673
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121202109.K7Mo5qnyM41T4BRpnhkcMqT6ovKtdnerrSLZ6WSFm0Q@z>

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 590474`
Commit: [`2dcde99ffc0652db6232701450f7523007cc2fab`](https://github.com/NixOS/nixpkgs/commit/2dcde99ffc0652db6232701450f7523007cc2fab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2dcde99ffc0652db6232701450f7523007cc2fab..pull/590474/head))
Merge: [`fb7cc860753aa03d7adc6f5596f834be21ee18cb`](https://github.com/NixOS/nixpkgs/commit/fb7cc860753aa03d7adc6f5596f834be21ee18cb)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/44942524923/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/cz9d5zg3pkicahr6m1460izf5b9ya7mg-nixpkgs-manual-26.11 \
  /nix/store/hsw71v6qdmzx3yijlmbblrh07hh613zj-kopuz-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/4864z6bmdnkp7cxq8m7gagp2j140g2iv-kopuz-1.0.1 \
  /nix/store/78q8a9w8m9n6l36bqlc9md2mldyigd8h-nixpkgs-manual-26.11
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- kopuz
- nixpkgs-manual

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- kopuz
- nixpkgs-manual
