From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] gitlab: 16.1.4 -> 16.3.1
Date: Tue, 05 Sep 2023 10:18:40 +0000
Message-ID: <253404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253404
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Continuing the efforts made in #245517.

## Description of changes
- Update gitlab: 16.1.4 -> 16.3.1
- Update gitlab-container-registry: 3.79.0 -> 3.82.0
- Add a module warning and release note about a possible database schema error that will require manual intervention.
- Fixes [CVE-2022-4343](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-4343)
- Fixes [CVE-2023-0120](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-0120)
- Fixes [CVE-2023-1279](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-1279)
- Fixes [CVE-2023-1555](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-1555)
- Fixes [CVE-2023-3205](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-3205)
- Fixes [CVE-2023-3915](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-3915)
- Fixes [CVE-2023-3950](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-3950)
- Fixes [CVE-2023-4018](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-4018)
- Fixes [CVE-2023-4378](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-4378)
- Fixes [CVE-2023-4630](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-4630)
- Fixes [CVE-2023-4638](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-4638)
- Fixes [CVE-2023-4647](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2023-4647)

## Things done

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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/253404
base-commit: 0c9813d7b5fbc9901f472b54f2eb3deeb41e632b
