From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seafile-{shared/client}: 9.0.2 -> 9.0.3
Date: Mon, 10 Jul 2023 15:03:14 +0000
Message-ID: <242601.c1629152080@nixpkgs.nixlore.dev>
In-Reply-To: <242601@nixpkgs.nixlore.dev>
References: <242601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242601#issuecomment-1629152080
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 242601` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- seafile-client
- seafile-shared

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

seafile-client:

got build log for '/nix/store/rc0kn0gmhn4sx064hml7hxa7qibqwni4-seafile-client-9.0.3' from 'daemon'
When evaluating attribute ‘seafile-client’:
warning: unused-argument
Unused argument: `qtbase`.
Near pkgs/applications/networking/seafile-client/default.nix:6:3:
```
  |
6 | , qtbase
  |   ^
```
