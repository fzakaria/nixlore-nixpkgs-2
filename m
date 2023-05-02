From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [22.11] gitlab: 15.11.0 -> 15.11.1
Date: Tue, 02 May 2023 10:05:01 +0000
Message-ID: <229448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229448
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #229447

###### Description of changes
https://about.gitlab.com/releases/2023/05/02/security-release-gitlab-15-11-1-released/

Fixes [CVE-2023-2182](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-2182)
Fixes [CVE-2023-1965](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-1965)
Fixes [CVE-2023-1621](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-1621)
Fixes [CVE-2023-2069](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-2069)
Fixes [CVE-2023-1178](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-1178)
Fixes [CVE-2023-0805](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-0805)
Fixes [CVE-2023-0756](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-0756)
Fixes [CVE-2023-1836](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-1836)
Fixes [CVE-2022-4376](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-4376)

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/229448
base-commit: 632422347863014de8df5498a62667e21c40b55c
