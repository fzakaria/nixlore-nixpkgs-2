From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [22.05] gitlab: 15.4.4 -> 15.4.6
Date: Thu, 01 Dec 2022 18:17:46 +0000
Message-ID: <203978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203978
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

https://about.gitlab.com/releases/2022/11/30/security-release-gitlab-15-6-1-released

Fixes [CVE-2022-4206](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-4206)
Fixes [CVE-2022-3820](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3820)
Fixes [CVE-2022-4205](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-4205)
Fixes [CVE-2022-3902](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3902)
Fixes [CVE-2022-4054](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-4054)
Fixes [CVE-2022-3572](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3572)
Fixes [CVE-2022-3482](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3482)
Fixes [CVE-2022-4255](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-4255)
Fixes [CVE-2022-3478](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3478)
Fixes [CVE-2022-4201](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-4201)

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203978
base-commit: af4d0d532f413ad2fbb3a13f47c98c9fca1948e1
