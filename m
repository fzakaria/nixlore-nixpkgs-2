From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gitlab: 15.6.2 -> 15.7.2
Date: Wed, 21 Dec 2022 17:37:29 +0000
Message-ID: <207127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207127
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
https://about.gitlab.com/releases/2022/12/22/gitlab-15-7-released/
https://about.gitlab.com/releases/2023/01/09/security-release-gitlab-15-7-2-released/

Fixes [CVE-2022-4037](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-4037)
Fixes [CVE-2022-3613](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3613)
Fixes [CVE-2022-4365](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-4365)
Fixes [CVE-2022-4342](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-4342)
Fixes [CVE-2022-3573](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3573)
Fixes [CVE-2022-4167](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-4167)
Fixes [CVE-2022-3870](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3870)
Fixes [CVE-2023-0042](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-0042)
Fixes [CVE-2022-4131](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-4131)
Fixes [CVE-2022-3514](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3514)
###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/207127
base-commit: 38d29cc9cf1862aeaa3cd25f376a6f91237246b6
