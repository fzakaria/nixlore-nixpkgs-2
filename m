From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/28] staging-next-23.05 iteration 4 - 2023-07-22
Date: Sat, 22 Jul 2023 17:53:39 +0000
Message-ID: <244867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244867
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- workflow docs: https://nixos.org/manual/nixpkgs/stable/#submitting-changes-stable-release-branches
- important job: https://hydra.nixos.org/job/nixpkgs/staging-next-23.05/unstable#tabs-constituents
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next-23.05
  https://hydra.nixos.org/jobset/nixos/staging-next-23.05-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next-23.05 PR: https://github.com/NixOS/nixpkgs/pull/243275
- - - 
##### Significant breakages
(will be edited based on progress)
- [x] gnutar and thus stdenv fails on `*-darwin`
  b33410d726f979d23e23e0cf6892592f6635fdca

---
GitHub: https://github.com/NixOS/nixpkgs/pull/244867
base-commit: f3fbbc36b4e179a5985b9ab12624e9dfe7989341
