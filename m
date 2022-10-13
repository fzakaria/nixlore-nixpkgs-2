From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tor-browser-bundle-bin: 11.5.2 -> 11.5.4
Date: Thu, 13 Oct 2022 08:41:29 +0000
Message-ID: <195780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195780
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Security and bugfix update: https://blog.torproject.org/new-release-tor-browser-1154/

> Tor Browser 11.5.4 backports the following security updates from Firefox ESR 102.3 to to Firefox ESR 91.13 on Windows, macOS and Linux:
>
>   * [CVE-2022-40959](https://www.mozilla.org/en-US/security/advisories/mfsa2022-41/#CVE-2022-40959)
>   * [CVE-2022-40960](https://www.mozilla.org/en-US/security/advisories/mfsa2022-41/#CVE-2022-40960)
>   * [CVE-2022-40958](https://www.mozilla.org/en-US/security/advisories/mfsa2022-41/#CVE-2022-40958)
>   * [CVE-2022-40956](https://www.mozilla.org/en-US/security/advisories/mfsa2022-41/#CVE-2022-40956)
>   * [CVE-2022-40962](https://www.mozilla.org/en-US/security/advisories/mfsa2022-41/#CVE-2022-40962)

In addition, I add a mirror for old TBB release files. This may be preferable to #191492. 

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
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

###### Pings

@FliegendeWurst @lourkeur

---
GitHub: https://github.com/NixOS/nixpkgs/pull/195780
base-commit: d7a7447b85bf95827f6f59ae2a46594d7d7a8adb
