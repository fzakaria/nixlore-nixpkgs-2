From: "mklca" <mklca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/config/swap: resolve swapfile issue !232229
Date: Tue, 16 May 2023 14:09:33 +0000
Message-ID: <232243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232243
X-GitHub-Login: mklca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Remove spurious template output responsible for !232339

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - 
        /nix/store/c9fbfjnv8ljk2sgvcvxh7fbycjavzlgi-vm-test-run-hibernate
        /nix/store/wvh8wz4q8g068n2kj61xhf3900pqar81-vm-test-run-swap-ab_and_ctrl-as-shift
        /nix/store/p6af9yvqklrg4q6xcyvf32j29dnxkv58-vm-test-run-misc
        /nix/store/q7z7ld7six2m1pjgc8vgpps88r8hvx7c-vm-test-run-swap-file-btrfs
        /nix/store/36zpk6yba07m27lhpj9plshxgg2jpz77-vm-test-run-swap-partition
        /nix/store/syp5c5p5vdg8d5vsf5srvfjmnmd05hqk-vm-test-run-swap-random-encryption
        /nix/store/2y0bd20b1n8sjskl5giys0a5vd4jb922-vm-test-run-zram-generator
  - ~~and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)~~
  - ~~or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)~~
  - ~~made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages~~
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- ~~[23.05 Release Notes (or backporting 22.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)~~
  - [ ] ~~(Package updates) Added a release notes entry if the change is major or breaking~~
  - [ ] ~~(Module updates) Added a release notes entry if the change is significant~~
    
    No change to visible module interface, this change corrects a defect in the original implementation.

  - [ ] ~~(Module addition) Added a release notes entry if adding a new NixOS module~~
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/232243
base-commit: 1fed46780de6d76c171e9ea70aa681f0c13fc949
