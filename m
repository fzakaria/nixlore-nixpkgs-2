From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] python-updates - major updates - 2022-12-29
Date: Thu, 29 Dec 2022 13:34:14 +0000
Message-ID: <208232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208232
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Major changes:
- Stop recursing into python39Packages
- Begin recursing into python311Packages
- See via https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks
- Drop python37

Jobset:
- https://hydra.nixos.org/jobset/nixpkgs/python-updates#tabs-evaluations

Reports:
- https://shells.darmstadt.ccc.de/~hexa/549.html

Dropped updates:
- sphinx 6.0; too early; several documentation builds fail, no issues/patches found
  - upgraded to 5.3.0 instead
- elasticsearch 8.x, breaks elasticsearch-dsl, which seems abandoned, but is still widely used

Needs help:
- [ ] Getting the `greenlet` tests running again https://hydra.nixos.org/build/203639056
- [x] Getting the `scikit-build` tests running again https://hydra.nixos.org/build/203635081
- [ ] `clevercsv` fails to build
  - `AttributeError: 'MinimalDistribution' object has no attribute 'set_defaults'`

TODO:
- [x] Collect open PRs
- [x] Bulk updates
- [x] Early fixes
- [x] Start Evaluation https://hydra.nixos.org/jobset/nixpkgs/python-updates

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208232
base-commit: 4acd5a978ba5047d6a638e310753ae2cf650c439
