From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/44] staging-next-22.11 - iteration 7 - 2023-04-13
Date: Thu, 13 Apr 2023 10:31:05 +0000
Message-ID: <226003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226003
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- workflow docs: https://nixos.org/manual/nixpkgs/stable/#submitting-changes-stable-release-branches
- important job: https://hydra.nixos.org/job/nixpkgs/staging-next-22.11/unstable#tabs-constituents
- jobset: https://hydra.nixos.org/jobset/nixpkgs/staging-next-22.11
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next-22.11 PR: https://github.com/NixOS/nixpkgs/pull/223595
- - - 
##### Significant breakages
(will be edited in future)
- [x] `libreoffice` tests https://hydra.nixos.org/build/215973648
  ~Probably~ broken by libxml2 update; hopefully a problem in the tests themselves.
- [x] `python3Packages.anyio` tests on *-linux https://hydra.nixos.org/build/216094585

---
GitHub: https://github.com/NixOS/nixpkgs/pull/226003
base-commit: 4bbbb536760e6176c4b127a8ef67978f80d06cff
