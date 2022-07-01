From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitlab: 15.1.0 -> 15.1.1
Date: Fri, 01 Jul 2022 15:14:34 +0000
Message-ID: <179810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179810
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
https://about.gitlab.com/releases/2022/06/30/critical-security-release-gitlab-15-1-1-released/

Fixes [CVE-2022-2185](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2185)
Fixes [CVE-2022-2235 ](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2235)
Fixes [CVE-2022-2230](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2230)
Fixes [CVE-2022-2229](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2229)
Fixes [CVE-2022-1983](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-1983)
Fixes [CVE-2022-1963](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-1963)
Fixes [CVE-2022-2228](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2228)
Fixes [CVE-2022-1981](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-1981)
Fixes [CVE-2022-2243](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2243)
Fixes [CVE-2022-2244](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2244)
Fixes [CVE-2022-1954](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-1954)
Fixes [CVE-2022-2270](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2270)
Fixes [CVE-2022-2250](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2250)
Fixes [CVE-2022-1999](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-1999)
Fixes [CVE-2022-2281](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2281)
Fixes [CVE-2022-2227](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2227)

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/179810
base-commit: ade5a53cf2bb873692a7a73071acf723a67eee1a
