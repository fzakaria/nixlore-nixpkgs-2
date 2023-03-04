From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next 2023-03-04
Date: Sat, 04 Mar 2023 01:46:02 +0000
Message-ID: <219444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219444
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
- previous staging-next: https://github.com/NixOS/nixpkgs/pull/216499

- - - 
##### Mass breakages

- [x]  `openjdk`, `jdk11`, `jdk17` fail to mv files in installPhase on aarch64-linux, e.g., https://hydra.nixos.org/build/211417115, https://github.com/NixOS/nixpkgs/issues/219513, bisected to 87bfed87336d693fcf2de10c9a1861ea4d6ca6ae @trofi
 - [x] nftables checked rules fails on aarch64-linux. `liblkl-hijack.so: undefined symbol: __aarch64_ldadd4_sync`, 
 https://hydra.nixos.org/build/211742721, https://hydra.nixos.org/build/211742732 @yu-re-ka

---
GitHub: https://github.com/NixOS/nixpkgs/pull/219444
base-commit: 3d02414b60f33bfeb1a0087ed502bc458c886478
