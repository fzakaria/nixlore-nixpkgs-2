From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.jaxopt: 0.5.5 -> 0.8.1
Date: Wed, 11 Oct 2023 19:07:53 +0000
Message-ID: <260359.r1672316011@nixpkgs.nixlore.dev>
In-Reply-To: <260359@nixpkgs.nixlore.dev>
References: <260359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260359#pullrequestreview-1672316011
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: bambi, blackjax and jaxopt builds are failing because of out-of-memory errors on my laptop.

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 260359` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

28 packages marked as broken and skipped:

- python310Packages.dalle-mini
- python310Packages.dalle-mini.dist
- python310Packages.distrax
- python310Packages.distrax.dist
- python310Packages.elegy
- python310Packages.elegy.dist
- python310Packages.flax
- python310Packages.flax.dist
- python310Packages.rlax
- python310Packages.rlax.dist
- python310Packages.treex
- python310Packages.treex.dist
- python310Packages.vqgan-jax
- python310Packages.vqgan-jax.dist
- python311Packages.dalle-mini
- python311Packages.dalle-mini.dist
- python311Packages.distrax
- python311Packages.distrax.dist
- python311Packages.elegy
- python311Packages.elegy.dist
- python311Packages.flax
- python311Packages.flax.dist
- python311Packages.rlax
- python311Packages.rlax.dist
- python311Packages.treex
- python311Packages.treex.dist
- python311Packages.vqgan-jax
- python311Packages.vqgan-jax.dist

  1 package failed to build and already failed to build on hydra master:

- python310Packages.bambi: log was empty

  5 packages failed to build and are new build failures:

- python310Packages.bambi.dist: log was empty
- python310Packages.blackjax: log was empty
- python310Packages.blackjax.dist: log was empty
- python310Packages.jaxopt: plain log <https://termbin.com/xg9bf>
- python310Packages.jaxopt.dist: plain log <https://termbin.com/cmlr>

14 packages built:

- python310Packages.chex
- python310Packages.chex.dist
- python310Packages.optax
- python310Packages.optax.dist
- python310Packages.optax.testsout
- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.chex
- python311Packages.chex.dist
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.optax
- python311Packages.optax.dist
- python311Packages.optax.testsout

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.blackjax.dist:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/blackjax/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
python310Packages.blackjax:

warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/blackjax/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
python311Packages.blackjax.dist:

got build log for '/nix/store/cj74aryi8rmc8vjisrs8482qh1dajp1y-python3.11-blackjax-1.0.0-dist' from 'daemon'
When evaluating attribute ‘python311Packages.blackjax.dist’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/blackjax/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
python311Packages.blackjax:

got build log for '/nix/store/vbr38qjpbkrw07dabna9a62g742c7qn9-python3.11-blackjax-1.0.0' from 'daemon'
When evaluating attribute ‘python311Packages.blackjax’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/blackjax/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
