From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tor-browser-bundle-bin: 11.5.4 -> 11.5.5
Date: Wed, 26 Oct 2022 15:05:46 +0000
Message-ID: <197921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197921
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Description of changes

Update with security fixes: https://blog.torproject.org/new-release-tor-browser-1155/

> Tor Browser 11.5.5 backports the following security updates from Firefox ESR 102.4 to to Firefox ESR 91.13 on Windows, macOS and Linux:
>
> -  [CVE-2022-40674: libexpat before 2.4.9 has a use-after-free in the doContent function in xmlparse.c](https://cve.mitre.org/cgi-bin/cvename.cgi?name=CVE-2022-40674)
>  - [CVE-2022-42927: Same-origin policy violation could have leaked cross-origin URLs](https://www.mozilla.org/en-US/security/advisories/mfsa2022-45/#CVE-2022-42927)
>  - [CVE-2022-42928: Memory Corruption in JS Engine](https://www.mozilla.org/en-US/security/advisories/mfsa2022-45/#CVE-2022-42928)
>  - [CVE-2022-42929: Denial of Service via window.print](https://www.mozilla.org/en-US/security/advisories/mfsa2022-45/#CVE-2022-42929)
>  - [CVE-2022-42932: Memory safety bugs fixed in Firefox 106 and Firefox ESR 102.4](https://www.mozilla.org/en-US/security/advisories/mfsa2022-45/#CVE-2022-42932)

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Pings: @lourkeur

---
GitHub: https://github.com/NixOS/nixpkgs/pull/197921
base-commit: f0260475c780cad31d8ed2ab207bed52e0aee221
