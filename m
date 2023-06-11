From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2023-06-11
Date: Sun, 11 Jun 2023 18:58:45 +0000
Message-ID: <237233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237233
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
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/235556
- - - 
##### Mass breakages
(will be edited based on progress)
- [x] debuginfod
  https://github.com/NixOS/nixpkgs/pull/235618#issuecomment-1585872346
- [x] `python311Packages.yarl` [details below](#issuecomment-1592409206)
- [ ]  `python311Packages.exceptiongroup` https://github.com/agronholm/exceptiongroup/issues/64

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237233
base-commit: 9fce0f6550d841237917fec0e566f9bbeabb385a
