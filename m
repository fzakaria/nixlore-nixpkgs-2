From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flask-migrate: 3.1.0 -> 4.0.2
Date: Sat, 28 Jan 2023 12:09:46 +0000
Message-ID: <212984.c1407385767@nixpkgs.nixlore.dev>
In-Reply-To: <212984@nixpkgs.nixlore.dev>
References: <212984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212984#issuecomment-1407385767
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 212984` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and already failed to build on hydra master:

- powerdns-admin: log was empty
- privacyidea: log was empty
- python310Packages.ihatemoney: log was empty
- python311Packages.ihatemoney: log was empty

3 packages built:

- pgadmin4
- python310Packages.flask_migrate
- python311Packages.flask_migrate

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.ihatemoney:

warning: unused-argument
Unused argument: `alembic`.
Near pkgs/development/python-modules/ihatemoney/default.nix:6:3:
```
  |
6 | , alembic
  |   ^
```
warning: unused-argument
Unused argument: `sqlalchemy-utils`.
Near pkgs/development/python-modules/ihatemoney/default.nix:32:3:
```
   |
32 | , sqlalchemy-utils
   |   ^
```
warning: unused-argument
Unused argument: `sqlalchemy-i18n`.
Near pkgs/development/python-modules/ihatemoney/default.nix:34:3:
```
   |
34 | , sqlalchemy-i18n
   |   ^
```
python311Packages.ihatemoney:

warning: unused-argument
Unused argument: `alembic`.
Near pkgs/development/python-modules/ihatemoney/default.nix:6:3:
```
  |
6 | , alembic
  |   ^
```
warning: unused-argument
Unused argument: `sqlalchemy-utils`.
Near pkgs/development/python-modules/ihatemoney/default.nix:32:3:
```
   |
32 | , sqlalchemy-utils
   |   ^
```
warning: unused-argument
Unused argument: `sqlalchemy-i18n`.
Near pkgs/development/python-modules/ihatemoney/default.nix:34:3:
```
   |
34 | , sqlalchemy-i18n
   |   ^
```
