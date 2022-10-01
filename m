From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.fjaraskupan: 2.0.1 -> 2.1.0
Date: Sat, 01 Oct 2022 16:02:24 +0000
Message-ID: <193874.c1264405956@nixpkgs.nixlore.dev>
In-Reply-To: <193874@nixpkgs.nixlore.dev>
References: <193874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193874#issuecomment-1264405956
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 193874` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- home-assistant-component-tests.fjaraskupan
- python310Packages.fjaraskupan
- python39Packages.fjaraskupan

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

home-assistant-component-tests.fjaraskupan:

got build log for '/nix/store/574gycm9iyh7cv9gqwms1lwjmzvg1rgg-homeassistant-test-fjaraskupan-2022.9.7' from 'daemon'
When evaluating attribute ‘home-assistant-component-tests.fjaraskupan’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/servers/home-assistant/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
