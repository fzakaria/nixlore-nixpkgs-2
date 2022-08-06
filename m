From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dvc-task: init at 0.1.2
Date: Sat, 06 Aug 2022 12:49:59 +0000
Message-ID: <185317.c1207209126@nixpkgs.nixlore.dev>
In-Reply-To: <185317@nixpkgs.nixlore.dev>
References: <185317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185317#issuecomment-1207209126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 185317` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- python310Packages.dvc-task
- python39Packages.dvc-task

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.dvc-task:

got build log for '/nix/store/s03n35f3mr0zfyprz1913cxm6s4inw0p-python3.10-dvc-task-0.1.2' from 'daemon'
When evaluating attribute ‘python310Packages.dvc-task’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'kombu>=5.3.0a1' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/dvc-task/default.nix:62:
```
   |
62 |     description = "Celery task queue used in DVC";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'celery>=5.3.0a1,<6' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/dvc-task/default.nix:62:
```
   |
62 |     description = "Celery task queue used in DVC";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md

python39Packages.dvc-task:

got build log for '/nix/store/0lvrbfk365y91gr6dpnl5arc7yr6k1ga-python3.9-dvc-task-0.1.2' from 'daemon'
When evaluating attribute ‘python39Packages.dvc-task’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'kombu>=5.3.0a1' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/dvc-task/default.nix:62:
```
   |
62 |     description = "Celery task queue used in DVC";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'celery>=5.3.0a1,<6' doesn't match anything in file 'setup.cfg'
Near pkgs/development/python-modules/dvc-task/default.nix:62:
```
   |
62 |     description = "Celery task queue used in DVC";
   | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
