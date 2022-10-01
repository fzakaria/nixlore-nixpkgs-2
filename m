From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.weconnect: 0.47.1 -> 0.48.1, python310Packages.weconnect-mqtt: 0.39.2 -> 0.40.1
Date: Sat, 01 Oct 2022 15:53:12 +0000
Message-ID: <193883.c1264403747@nixpkgs.nixlore.dev>
In-Reply-To: <193883@nixpkgs.nixlore.dev>
References: <193883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193883#issuecomment-1264403747
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 193883` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- python310Packages.weconnect
- python310Packages.weconnect-mqtt
- python39Packages.weconnect
- python39Packages.weconnect-mqtt

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.weconnect-mqtt:

got build log for '/nix/store/7ds1h3xda87s8jhgyz0zyc196x2ha3yn-python3.10-weconnect-mqtt-0.40.1' from 'daemon'
When evaluating attribute ‘python310Packages.weconnect-mqtt’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'weconnect[Images]~=0.40.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/weconnect-mqtt/default.nix:50:
```
   |
50 |     description = "Python client that publishes data from Volkswagen WeConnect";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.weconnect-mqtt:

got build log for '/nix/store/3bx38lylg692fz5mf78hydb29hqqq4w7-python3.9-weconnect-mqtt-0.40.1' from 'daemon'
When evaluating attribute ‘python39Packages.weconnect-mqtt’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'weconnect[Images]~=0.40.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/weconnect-mqtt/default.nix:50:
```
   |
50 |     description = "Python client that publishes data from Volkswagen WeConnect";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
