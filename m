From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging-20.09] openblas: 0.3.10 -> 0.3.12
Date: Thu, 07 Jan 2021 19:07:29 +0000
Message-ID: <108709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108709
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this backports the following commits from `master` to 20.09:

* f52263ced09 treewide: Start to break up static overlay
* d1d536cc07f openblas: 0.3.10 -> 0.3.12
* f715602febc Revert "openblas: 0.3.10 -> 0.3.12"
* 840c20169e9 Merge pull request #101715 from r-ryantm/auto-update/openblas
* e1a59dddd08 openblas: 0.3.10 -> 0.3.12
* 4e291519102 Revert "Merge pull request #101780 from glittershark/bump-openblas"
* 3b4cd4f4dac openblas: 0.3.10 -> 0.3.12
* 692d219a931 Merge staging-next into staging
* 7902256cfd1 openblas: enable multiple outputs
* 92d7b38e89a openblas: enable on ppc64le

The motivation is to unbreak building `python36Packages.scipy` (see
issue 92458)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108709
base-commit: 9e87613bb5ba32b8389bf5373c000885f930f580
