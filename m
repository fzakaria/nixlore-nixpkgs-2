From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] dotnet-sdk_6: 6.0.408 -> 6.0.410, dotnet-sdk_7: 7.0.302 -> 7.0.304, dotnet-sdk_8: 8.0.100-preview.4.23260.5 -> 8.0.100-preview.5.23303.2
Date: Tue, 13 Jun 2023 18:07:29 +0000
Message-ID: <237602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237602
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
https://github.com/dotnet/core/blob/main/release-notes/6.0/6.0.18/6.0.18.md
https://github.com/dotnet/core/blob/main/release-notes/7.0/7.0.7/7.0.7.md
https://github.com/dotnet/core/blob/main/release-notes/8.0/preview/8.0.0-preview.5.md

Includes fixes for the following vulnerabilities:
[CVE-2023-24895](https://msrc.microsoft.com/update-guide/vulnerability/CVE-2023-24895), [CVE-2023-24895](https://msrc.microsoft.com/update-guide/vulnerability/CVE-2023-24895), [CVE-2023-24897](https://msrc.microsoft.com/update-guide/vulnerability/CVE-2023-24897) (critical), [CVE-2023-24936](https://msrc.microsoft.com/update-guide/vulnerability/CVE-2023-24936), [CVE-2023-29331](https://msrc.microsoft.com/update-guide/vulnerability/CVE-2023-29331), [CVE-2023-29337](https://msrc.microsoft.com/update-guide/vulnerability/CVE-2023-29337), [CVE-2023-32032](https://msrc.microsoft.com/update-guide/vulnerability/CVE-2023-32032), [CVE-2023-33126](https://msrc.microsoft.com/update-guide/vulnerability/CVE-2023-33126), [CVE-2023-33128](https://msrc.microsoft.com/update-guide/vulnerability/CVE-2023-33128), [CVE-2023-33135](https://msrc.microsoft.com/update-guide/vulnerability/CVE-2023-33135)

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237602
base-commit: b753a7498bfadcbdea21f1f26a7574c3441cbed4
