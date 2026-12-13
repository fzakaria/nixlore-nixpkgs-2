From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnu-cim, pokemonsay, pulsar, rmate-sh, silice: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 07:48:52 +0000
Message-ID: <601267.c7668456962@nixpkgs.nixlore.dev>
In-Reply-To: <601267@nixpkgs.nixlore.dev>
References: <601267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601267#issuecomment-7668456962
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 601267`
Commit: [`2a094bfe61987fb47e2b12a173952d4ac537c1f0`](https://github.com/NixOS/nixpkgs/commit/2a094bfe61987fb47e2b12a173952d4ac537c1f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2a094bfe61987fb47e2b12a173952d4ac537c1f0..pull/601267/head))
Merge: [`df3defd39bae56abce83292b8f1d764774e8c487`](https://github.com/NixOS/nixpkgs/commit/df3defd39bae56abce83292b8f1d764774e8c487)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48974133681/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iwyr5wbdz9qn06ng0lgyfcl2fn896fq2-gnu-cim-5.1 \
  /nix/store/9mrpw8a2avn48dldi6ly7sn2d1k74yyc-pulsar-1.133.1 \
  /nix/store/1ml65vibkd1bxk8jb6z5qwkn93iz5zkh-gnu-cim-5.1-info \
  /nix/store/4cshg4zkizragn81yl6sg6jrih31j1i1-gnu-cim-5.1-lib \
  /nix/store/b6cqd1r4hkxrrx7s68azxdqn52mcrnly-gnu-cim-5.1-man \
  /nix/store/8z5q8v13w2y07m8czd16lifcclmcz4gk-pokemonsay-2.0.0 \
  /nix/store/gpknny2pn12sjsym9ddhrs8bnif3kfwg-rmate-1.0.2 \
  /nix/store/p6af46v7b9675cyjfar8fznh7sg08z33-silice-0-unstable-2026-06-18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lxj2flmpfy13d4hb512p22samjp3mnjj-silice-0-unstable-2026-06-18 \
  /nix/store/vhbcfsix8d04grivbsbjlzpdzrhnrr5v-pulsar-1.133.1 \
  /nix/store/q9jg1hjn6c4kdwi22mzcrmy4dn7hvrdz-pokemonsay-2.0.0 \
  /nix/store/crw9m57cxjs5l43ama4iywff52wa4s1c-rmate-1.0.2 \
  /nix/store/kgiq1bnf76b1p2zchfxinkix6qf0n6kk-gnu-cim-5.1-info \
  /nix/store/nkq30zm693l55da16qrvgm97k8r0pvjp-gnu-cim-5.1 \
  /nix/store/r2bhzx748pfhlvnz7mkp46gdz7kcj9d3-gnu-cim-5.1-man \
  /nix/store/py0ibpnw5nrmr13pnhsjl2fwg0c7f1z6-gnu-cim-5.1-lib
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wnzhhribzbjhdrwan9p61npq9jpr54bq-pokemonsay-2.0.0 \
  /nix/store/hi97a42p18x0jy0lb8ivcw17fl8wwvdm-silice-0-unstable-2026-06-18
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- gnu-cim
- pokemonsay
- rmate-sh
- silice
- pulsar

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- gnu-cim
- pokemonsay
- rmate-sh
- silice
- pulsar

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- pokemonsay
- silice
