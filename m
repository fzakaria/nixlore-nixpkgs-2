From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.govee-ble: 0.19.0 -> 0.19.1
Date: Sat, 01 Oct 2022 16:02:21 +0000
Message-ID: <193875.c1264405918@nixpkgs.nixlore.dev>
In-Reply-To: <193875@nixpkgs.nixlore.dev>
References: <193875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193875#issuecomment-1264405918
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 193875` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- home-assistant-component-tests.govee_ble
- python310Packages.govee-ble
- python39Packages.govee-ble

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

home-assistant-component-tests.govee_ble:

got build log for '/nix/store/hxzjc39i2pn6w0cl92k747614243wvj9-homeassistant-test-govee_ble-2022.9.7' from 'daemon'
When evaluating attribute ‘home-assistant-component-tests.govee_ble’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/servers/home-assistant/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
