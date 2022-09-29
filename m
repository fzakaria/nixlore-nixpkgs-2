From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitlab: 15.4.0 -> 15.4.1
Date: Thu, 29 Sep 2022 21:07:21 +0000
Message-ID: <193582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193582
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
https://about.gitlab.com/releases/2022/09/29/security-release-gitlab-15-4-1-released/

Fixes [CVE-2022-3283](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3283)
Fixes [CVE-2022-3060](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3060)
Fixes [CVE-2022-2904](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2904)
Fixes [CVE-2022-3018](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3018)
Fixes [CVE-2022-3291](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3291)
Fixes [CVE-2022-3067](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3067)
Fixes [CVE-2022-2882](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-2882)
Fixes [CVE-2022-3066](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3066)
Fixes [CVE-2022-3286](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3286)
Fixes [CVE-2022-3285](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3285)
Fixes [CVE-2022-3330](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3330)
Fixes [CVE-2022-3351](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3351)
Fixes [CVE-2022-3288](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3288)
Fixes [CVE-2022-3293](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3293)
Fixes [CVE-2022-3279](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3279)
Fixes [CVE-2022-3325](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-3325)
Fixes [CVE-2022-31107](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-31107)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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

Will mark as ready once built and the test passed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/193582
base-commit: de9b0d1c04a07bbf55b70169623ac473f8f2c8d4
