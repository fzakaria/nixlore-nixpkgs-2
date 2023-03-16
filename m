From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2023-03-16
Date: Thu, 16 Mar 2023 10:28:38 +0000
Message-ID: <221461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221461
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
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/219444

- - - 
##### Mass breakages
- Fallout from libxcrypt changes:
  - [x] `perlPackages.Authen-Simple` a973339324430  https://hydra.nixos.org/build/213019520
  - [x] `dovecot` #222022 
  - [x] `perlPackages.Plack` #223138
- Fallout from patchelf update, e.g. emacs
  - [x] Plan is to revert the update to `patchelfStable`.
- Misc.: 
  - [x] liblapack issues on x86_64-darwin (e.g. numpy): avoided by rebuilding cb10bd6cb34e5cf093340b14852844dd82de0813
  - [x] `snappy` on x86_64-darwin https://hydra.nixos.org/build/213305017  https://github.com/NixOS/nixpkgs/pull/221461/commits/2a21328f7e0b751c6ec1f2539cb07dc8e85c8e43

##### Fixes

Closes #222180

---
GitHub: https://github.com/NixOS/nixpkgs/pull/221461
base-commit: c0eaef738291600525a2a53d9031376aa4183f5e
