From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mautrix-telegram: 0.11.3 -> 0.12.0 and rework packaging
Date: Sun, 04 Sep 2022 11:12:09 +0000
Message-ID: <183261.c1236313721@nixpkgs.nixlore.dev>
In-Reply-To: <183261@nixpkgs.nixlore.dev>
References: <183261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183261#issuecomment-1236313721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 183261` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

7 packages built:

- mautrix-facebook
- mautrix-signal
- mautrix-telegram
- python310Packages.cryptg
- python310Packages.mautrix (python310Packages.mautrix-appservice)
- python39Packages.cryptg
- python39Packages.mautrix (python39Packages.mautrix-appservice)

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

mautrix-facebook:

got build log for '/nix/store/iga51gppabpl1vgza22ja88y36wf27y4-python3.10-mautrix-facebook-unstable-2022-05-06' from 'daemon'
When evaluating attribute ‘mautrix-facebook’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/servers/mautrix-facebook/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
mautrix-signal:

got build log for '/nix/store/p87prdp3fbv753174ndxcll3pgdxknwh-python3.10-mautrix-signal-0.3.0' from 'daemon'
When evaluating attribute ‘mautrix-signal’:
warning: python-include-tests
Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/mautrix-signal/default.nix:56:
```
   |
56 |     description = "A Matrix-Signal puppeting bridge";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

mautrix-telegram:

got build log for '/nix/store/idpny4idq896svqngsrcb7y4vv2yh9m9-python3.10-mautrix-telegram-0.12.0' from 'daemon'
When evaluating attribute ‘mautrix-telegram’:
warning: unused-argument
Unused argument: `mautrix-telegram`.
Near pkgs/servers/mautrix-telegram/default.nix:3:3:
```
  |
3 | , mautrix-telegram
  |   ^
```
