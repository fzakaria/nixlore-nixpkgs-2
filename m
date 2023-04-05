From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2023-04-05
Date: Wed, 05 Apr 2023 11:12:44 +0000
Message-ID: <224806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224806
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Helpful links

- workflow docs: https://nixos.org/manual/nixpkgs/unstable/#submitting-changes-commit-policy
- important jobs:
  https://hydra.nixos.org/job/nixpkgs/staging-next/unstable#tabs-constituents
  https://hydra.nixos.org/job/nixos/staging-next-small/tested
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next
  https://hydra.nixos.org/jobset/nixos/staging-next-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/221461

- - - 
##### Mass breakages
- [x] `python3Packages.scikit-learn` (both python versions on `*-linux`)  https://hydra.nixos.org/build/215195834
  46f29d4bd63 (just workaround for now)
- [x] various (aarch64-)darwin packages now fail due to trying to use the `accelerate` framework (and failing to find it)
  https://hydra.nixos.org/build/215252174#tabs-buildsteps
  https://hydra.nixos.org/build/215284720
  https://github.com/NixOS/nixpkgs/pull/225378
- [x] some variants of `llvmPackages_*` got broken ~by glibc upgrade (most likely)~
  https://hydra.nixos.org/build/214886749
  https://hydra.nixos.org/build/215014044
  https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1503839083

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224806
base-commit: c70dabd94612630c6857b2200e8e1176d458b672
