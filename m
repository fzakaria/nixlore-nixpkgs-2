From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sdrpp: init at 1.0.4
Date: Mon, 18 Oct 2021 07:38:20 +0000
Message-ID: <142058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142058
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

> **[SDR++](https://github.com/AlexandreRouma/SDRPlusPlus)** is a cross-platform and open source SDR software with the aim of being bloat free and simple to use.

[![Packaging status](https://repology.org/badge/tiny-repos/sdr%2B%2B.svg)](https://repology.org/project/sdr%2B%2B/versions)

Packaged dependencies:
* [airspyhf](https://github.com/airspy/airspyhf) - user mode driver for Airspy HF+ [![Packaging status](https://repology.org/badge/tiny-repos/airspyhf.svg)](https://repology.org/project/airspyhf/versions)
* [libad9361](https://github.com/analogdevicesinc/libad9361-iio) - IIO AD9361 library [![Packaging status](https://repology.org/badge/tiny-repos/libad9361-iio.svg)](https://repology.org/project/libad9361-iio/versions)

###### Things done
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142058
base-commit: 22e732d03cc5b76dfd4c81f7dc523ad65a795d2b
