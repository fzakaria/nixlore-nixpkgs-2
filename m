From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mailsuite: 1.9.4 -> 1.9.5
Date: Mon, 15 Aug 2022 09:20:58 +0000
Message-ID: <186745.c1214807508@nixpkgs.nixlore.dev>
In-Reply-To: <186745@nixpkgs.nixlore.dev>
References: <186745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186745#issuecomment-1214807508
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 186745` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- parsedmarc (python310Packages.parsedmarc)
- python310Packages.mailsuite
- python39Packages.mailsuite
- python39Packages.parsedmarc

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

parsedmarc:

got build log for '/nix/store/akwh7vcnxkd744xvvbc09jwp0r63x3g1-python3.10-parsedmarc-8.2.0' from 'daemon'
When evaluating attribute ‘parsedmarc’:
warning: unused-argument
Unused argument: `python`.
Near pkgs/development/python-modules/parsedmarc/default.nix:6:3:
```
  |
6 | , python
  |   ^
```
