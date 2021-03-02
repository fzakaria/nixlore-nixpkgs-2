From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openlp: init at 2.4.6
Date: Tue, 02 Mar 2021 16:13:56 +0000
Message-ID: <91291.c789024085@nixpkgs.nixlore.dev>
In-Reply-To: <91291@nixpkgs.nixlore.dev>
References: <91291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91291#issuecomment-789024085
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 91291` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and already failed to build on hydra master:

- openlp: log was empty
- openlpFull: log was empty

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

openlpFull:

warning: unused-argument
Unused argument: `mock`.
Near pkgs/applications/misc/openlp/lib.nix:7:49:
```
  |
7 | , alembic, beautifulsoup4, chardet, lxml, Mako, mock, nose, pyenchant
  |                                                 ^
```
warning: unused-argument
Unused argument: `nose`.
Near pkgs/applications/misc/openlp/lib.nix:7:55:
```
  |
7 | , alembic, beautifulsoup4, chardet, lxml, Mako, mock, nose, pyenchant
  |                                                       ^
```
openlp:

warning: unused-argument
Unused argument: `mock`.
Near pkgs/applications/misc/openlp/lib.nix:7:49:
```
  |
7 | , alembic, beautifulsoup4, chardet, lxml, Mako, mock, nose, pyenchant
  |                                                 ^
```
warning: unused-argument
Unused argument: `nose`.
Near pkgs/applications/misc/openlp/lib.nix:7:55:
```
  |
7 | , alembic, beautifulsoup4, chardet, lxml, Mako, mock, nose, pyenchant
  |                                                       ^
```
