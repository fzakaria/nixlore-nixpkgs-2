From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] python-updates - major updates - 2023-02-27
Date: Mon, 27 Feb 2023 13:36:33 +0000
Message-ID: <218614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218614
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another round of major updates, since it has been two months since the last one.

Jobset:
- https://hydra.nixos.org/jobset/nixpkgs/python-updates#tabs-evaluations

Reports:
- https://malob.github.io/nix-review-tools-reports/nixpkgs:python-updates/nixpkgs_python-updates_1791426.html

Dropped updates:
- elasticsearch 8.x, breaks elasticsearch-dsl, which seems abandoned, but is still widely used
- sphinx >6 fails to import extensions, needs investigation
- bokeh, panel still isn't ready, also https://github.com/NixOS/nixpkgs/pull/215406
- catalogue, 2.1.0 was yanked
- tensorboard 2.12, went out of sync with tensorflow

Needs help:
- aws-sam-translator fails its tests with NoRegionError in botocore
  - disabled all tests for now.

TODO:
- [x] Collect open PRs
- [x] Bulk updates
- [x] Early fixes
- [x] Start Evaluation https://hydra.nixos.org/jobset/nixpkgs/python-updates

---

Closes #218443

---
GitHub: https://github.com/NixOS/nixpkgs/pull/218614
base-commit: d6d83488a774a789a902c3b4f462faa922acf106
