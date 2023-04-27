From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2023-04-27
Date: Thu, 27 Apr 2023 08:21:11 +0000
Message-ID: <228476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228476
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [23.05 schedule](https://github.com/NixOS/nixpkgs/issues/223562), this this iteration _can't_ contain breaking changes to [Release Critical Packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html).

##### Helpful links

- workflow docs: https://nixos.org/manual/nixpkgs/unstable/#submitting-changes-commit-policy
- important jobs:
  https://hydra.nixos.org/job/nixpkgs/staging-next/unstable#tabs-constituents
  https://hydra.nixos.org/job/nixos/staging-next-small/tested
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next
  https://hydra.nixos.org/jobset/nixos/staging-next-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/226795
- - - 
##### Mass breakages
(will be edited based on progress)
- [x] `mesa`  https://gitlab.freedesktop.org/mesa/mesa/-/issues/8827
  307c3bdd0f95

---
GitHub: https://github.com/NixOS/nixpkgs/pull/228476
base-commit: b87aa622984386d68666ad966270e37a1df8c4c1
