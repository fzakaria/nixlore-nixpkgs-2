From: "qjoly" <qjoly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] k9s: 0.27.3 -> 0.27.4
Date: Mon, 08 May 2023 09:06:45 +0000
Message-ID: <230636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230636
X-GitHub-Login: qjoly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes
**k9s: 0.27.3 -> 0.27.4**
Changelog:
Resolved Issues
    https://github.com/derailed/k9s/issues/2072 Triggered Job from cronjob is missing annotations
    https://github.com/derailed/k9s/issues/2024 Allow customization of log indicators with skin theme
    https://github.com/derailed/k9s/issues/1971 Zip binary for windows

### Contributed PRs

    https://github.com/derailed/k9s/pull/2073 Fix for missing Job annotations created from Cronjob
    https://github.com/derailed/k9s/pull/2069 Unify all go version to 1.20
    https://github.com/derailed/k9s/pull/2067 Create narsingh skin
    https://github.com/derailed/k9s/pull/2054 Update setup-go action, with caching
    https://github.com/derailed/k9s/pull/2045 Fix: (views) use saved context view when switching
    https://github.com/derailed/k9s/pull/2041 Feat: allow customization of log indicator toggles
    https://github.com/derailed/k9s/pull/2030 Updated monokai skin with help styles, and more monokai appropriate colors
    https://github.com/derailed/k9s/pull/2027 Roles are rendered using same colorer function from skin
    https://github.com/derailed/k9s/pull/2045 Fix: (views) use saved context view when switching\
    https://github.com/derailed/k9s/pull/2011 Fix https://github.com/derailed/k9s/issues/2007: Remove debug command
    https://github.com/derailed/k9s/pull/2006 Feat: add support for renaming contexts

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230636
base-commit: 2bb88378bd43661b695d983d02cdca8be5e001fd
