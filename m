From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doxygen: 1.8.20 -> 1.9.3
Date: Sat, 12 Mar 2022 00:26:16 +0000
Message-ID: <163718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163718
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Latest upstream release: https://www.doxygen.nl/download.html#latestsrc

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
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
  ```console
  $ nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
  ...
  7 packages added:
  blas-ilp64 (init at 3) furnace (init at 0.5.6) lapack-ilp64 (init at 3) python310Packages.django_2 (init at 2.2.27) python39Packages.django_2 (init at 2.2.27) wxGTK30-gtk2 (init at 3.0.5) wxGTK31-gtk2 (init at 3.1.5)

  37673 packages updated:
  ...

  11 packages removed:
  pytest-check-hook (†) pytest-check-hook (†) python3.10-bitcoin-price-api (†0.0.4) python3.10-Django (†3.2.12) python3.10-nose-cover3 (†0.1.0) python3.10-pytest (†6.1.2) python3.9-bitcoin-price-api (†0.0.4) python3.9-Django (†3.2.12) python3.9-nose-cover3 (†0.1.0) python3.9-pytest (†6.1.2) zeroc-ice (†3.6.5)
  ```
  I did not try to compile all of these on my laptop.
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/163718
base-commit: 46baf627e21a3199b56e7fef95963a9c47b06042
