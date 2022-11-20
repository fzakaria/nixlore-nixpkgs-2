From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.tensorflow: 2.10.0 -> 2.10.1, tensorflow-bin: 2.9.1 -> 2.9.3
Date: Sun, 20 Nov 2022 01:58:45 +0000
Message-ID: <201997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201997
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41883
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41911
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41909
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41908
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41901
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41907
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41900
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41899
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41898
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41896
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41897
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41894
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41895
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41891
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41893
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41889
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41890
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41887
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41888
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41886
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41880
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41884
https://web.nvd.nist.gov/view/vuln/detail?vulnId=CVE-2022-41885

:sweat_drops:

Similar bumps are available for versions in stable, but this can't just be backported.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/201997
base-commit: ec49571a0d717767e653034f49aec0c2f83288a0
