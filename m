From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/48] staging-next 2022-04-10
Date: Sun, 10 Apr 2022 13:36:39 +0000
Message-ID: <168140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168140
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made this iteration a bit special, focused on security fixes and important bugfixes.  And perhaps some other changes that have very low breaking potential.  The purpose is to try making this iteration very fast, without requiring human work to progress, so that we don't block some notable problems:
- zlib update regressions:
  * https://github.com/NixOS/nixpkgs/issues/167708
  * https://github.com/NixOS/nixpkgs/pull/167395
  * https://github.com/NixOS/nixpkgs/issues/167115
- firefox addons: https://github.com/NixOS/nixpkgs/issues/167785
- - -
workflow docs: https://nixos.org/manual/nixpkgs/unstable/#submitting-changes-commit-policy
constitutents: https://hydra.nixos.org/job/nixpkgs/staging-next/unstable#tabs-constituents
jobset: https://hydra.nixos.org/jobset/nixpkgs/staging-next

Previous staging-next: https://github.com/NixOS/nixpkgs/pull/165406

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168140
base-commit: e45e7cab9af6076075c0ecfed97de8f01043026a
