From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2023-09-28
Date: Thu, 28 Sep 2023 07:57:52 +0000
Message-ID: <257792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257792
X-GitHub-Login: vcunat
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
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/255658
- - - 
##### Mass breakages
(will be edited based on progress)
- [x] `nix` and others on darwin: [link below](#issuecomment-1744455146)
- [x] `curl` fallout on darwin
  https://github.com/NixOS/nixpkgs/pull/260378#issuecomment-1761246397
  fixed enough as of 108f00eaae57d8fa66f, I hope.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/257792
base-commit: 76d4d2e76b2b8281aa297d164a9eb410bf81319a
