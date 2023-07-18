From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Python updates 2023-07-18
Date: Tue, 18 Jul 2023 08:33:21 +0000
Message-ID: <244135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244135
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a major python update cycle that we do every once in a while.

https://hydra.nixos.org/job/nixpkgs/python-updates/tested#tabs-constituents

Things to watch out for:
- some core library updates which are known to have deprecations, be picky or cause regressions hence they where not included in regular staging PRs or where reverted before
  - to name a few: pluggy, cryptography, httpx, meson-python, scipy

TODO:
- update sphinx

Packages known to have breaking changes and still needing fixes:
- baserow ✔️
- netbox ✔️
- peering-manager ✔️
- python310Packages.drf-spectacular ✔️
- python310Packages.apscheduler (because of the tzlocal update) ✔️
- nbformat

Evaluations will appear shortly over at https://hydra.nixos.org/jobset/nixpkgs/python-updates.

The previous cycle can be found in #218614.

Closes #244325

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244135
base-commit: 52d3944057f9f2a50f64d18896583f5eead61e02
