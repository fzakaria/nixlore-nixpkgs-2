From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pysnmplib: 5.0.20 -> 5.0.21
Date: Tue, 14 Feb 2023 08:39:52 +0000
Message-ID: <216272.c1429334566@nixpkgs.nixlore.dev>
In-Reply-To: <216272@nixpkgs.nixlore.dev>
References: <216272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216272#issuecomment-1429334566
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 216272` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

8 packages built:

- home-assistant-component-tests.brother
- home-assistant-component-tests.snmp
- python310Packages.atenpdu
- python310Packages.brother
- python310Packages.pysnmplib
- python311Packages.atenpdu
- python311Packages.brother
- python311Packages.pysnmplib

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

home-assistant-component-tests.brother:

got build log for '/nix/store/g6zmqkmij25x4swiizlz1fvwa2axdryv-homeassistant-test-brother-2023.2.4' from 'daemon'
When evaluating attribute ‘home-assistant-component-tests.brother’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/servers/home-assistant/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
home-assistant-component-tests.snmp:

got build log for '/nix/store/fx7mgw8mvpw80nl2zn5wvks3pnpagnjd-homeassistant-test-snmp-2023.2.4' from 'daemon'
When evaluating attribute ‘home-assistant-component-tests.snmp’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/servers/home-assistant/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
