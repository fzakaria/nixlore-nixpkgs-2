From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] Batch update aws packages
Date: Thu, 07 Jul 2022 03:19:57 +0000
Message-ID: <180422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180422
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

- aws-c-io: 0.11.0 -> 0.11.2 https://github.com/awslabs/aws-c-io/releases/tag/v0.11.2
- aws-c-common: 0.7.0 -> 0.7.4 https://github.com/awslabs/aws-c-common/releases/tag/v0.7.4
- aws-c-event-stream: 0.2.7 -> 0.2.12 https://github.com/awslabs/aws-c-event-stream/releases/tag/v0.2.12
- aws-c-http: 0.6.15 -> 0.6.17 https://github.com/awslabs/aws-c-http/releases/tag/v0.6.17
- aws-c-mqtt: 0.7.10 -> 0.7.11 https://github.com/awslabs/aws-c-mqtt/releases/tag/v0.7.11
- aws-c-s3: 0.1.39 -> 0.1.43 https://github.com/awslabs/aws-c-s3/releases/tag/v0.1.43
- aws-crt-cpp: 0.17.28 -> 0.17.32 https://github.com/awslabs/aws-crt-cpp/releases/tag/v0.17.32

Closes #184790
Closes #184787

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
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.11 Release Notes (or backporting 22.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2211-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Closes #180614
Closes #180428

---
GitHub: https://github.com/NixOS/nixpkgs/pull/180422
base-commit: a6cb63cf4b30bc8203dd4a0d5661351d629d7491
