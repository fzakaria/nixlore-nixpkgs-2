From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/98] staging-next 2023-05-02
Date: Tue, 02 May 2023 08:11:14 +0000
Message-ID: <229429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229429
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to [23.05 schedule](https://github.com/NixOS/nixpkgs/issues/223562), this this iteration is the last one allowed to contain breaking changes (except desktop environments).

##### Helpful links

- workflow docs: https://nixos.org/manual/nixpkgs/unstable/#submitting-changes-commit-policy
- important jobs:
  https://hydra.nixos.org/job/nixpkgs/staging-next/unstable#tabs-constituents
  https://hydra.nixos.org/job/nixos/staging-next-small/tested
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next
  https://hydra.nixos.org/jobset/nixos/staging-next-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/228476
- - - 
##### Mass breakages
(will be edited based on progress)
- [x] `python311Packages.pytest-benchmark` (all platforms but 3.11 only)
- [ ] `notmuch`
  https://hydra.nixos.org/build/218564125#tabs-buildsteps
  1d6af3f76205890d1bbe6c948d8f0b18632e77bb

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229429
base-commit: 24b162805d7e24997c6736444726b2652e918256
