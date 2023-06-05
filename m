From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gitlab: 16.0.1 -> 16.0.2
Date: Mon, 05 Jun 2023 21:03:32 +0000
Message-ID: <236150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236150
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`release-22.11` backport in #236153

###### Description of changes

https://gitlab.com/gitlab-org/gitlab/-/blob/v16.0.2-ee/CHANGELOG.md

Fixes [CVE-2023-2442](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-2442)
Fixes [CVE-2023-2199](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-2199)
Fixes [CVE-2023-2198](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-2198)
Fixes [CVE-2023-2132](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-2132)
Fixes [CVE-2023-0121](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-0121)
Fixes [CVE-2023-2589](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-2589)
Fixes [CVE-2023-2015](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-2015)
Fixes [CVE-2023-2485](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-2485)
Fixes [CVE-2023-2001](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-2001)
Fixes [CVE-2023-0921](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-0921)
Fixes [CVE-2023-1204](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-1204)
Fixes [CVE-2023-0508](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-0508)
Fixes [CVE-2023-1825](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-1825)
Fixes [CVE-2023-2013](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-2013)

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
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236150
base-commit: 932fc16b263f26803d3960e4400bc13dde84a972
