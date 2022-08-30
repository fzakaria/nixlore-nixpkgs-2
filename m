From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitlab: 15.3.1 -> 15.3.2
Date: Tue, 30 Aug 2022 19:01:04 +0000
Message-ID: <189005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189005
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
https://about.gitlab.com/releases/2022/08/30/critical-security-release-gitlab-15-3-2-released/

Resolves [CVE-2022-2992](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2992)
Resolves [CVE-2022-2865](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2865)
Resolves [CVE-2022-2527](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2527)
Resolves [CVE-2022-2592](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2592)
Resolves [CVE-2022-2533](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2533)
Resolves [CVE-2022-2455](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2455)
Resolves [CVE-2022-2428](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2428)
Resolves [CVE-2022-2908](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2908)
Resolves [CVE-2022-2630](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2630)
Resolves [CVE-2022-2931](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2931)
Resolves [CVE-2022-2907](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2907)
Resolves [CVE-2022-3031](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3031)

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
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189005
base-commit: 578f231a53bfbedfad4b4cc17547f67ed99a72ba
