From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pylutron-caseta: 0.15.2 -> 0.16.0
Date: Sat, 01 Oct 2022 16:00:20 +0000
Message-ID: <193878.c1264405084@nixpkgs.nixlore.dev>
In-Reply-To: <193878@nixpkgs.nixlore.dev>
References: <193878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193878#issuecomment-1264405084
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 193878` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

3 packages built:

- home-assistant-component-tests.lutron_caseta
- python310Packages.pylutron-caseta
- python39Packages.pylutron-caseta

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

home-assistant-component-tests.lutron_caseta:

got build log for '/nix/store/4npwbsmn3wdmq17qmm7hzsd5lzjq8f6c-homeassistant-test-lutron_caseta-2022.9.7' from 'daemon'
When evaluating attribute ‘home-assistant-component-tests.lutron_caseta’:
warning: unused-argument
Unused argument: `fetchpatch`.
Near pkgs/servers/home-assistant/default.nix:5:3:
```
  |
5 | , fetchpatch
  |   ^
```
