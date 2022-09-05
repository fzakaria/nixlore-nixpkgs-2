From: "0xperp" <0xperp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] solana-validator 1.10.35
Date: Mon, 05 Sep 2022 15:23:36 +0000
Message-ID: <189872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189872
X-GitHub-Login: 0xperp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Solana](https://solana.com) was added in pull #121009 along with a few other updates like #169506 (added an `update.sh` script) and #152055 (fixed a few dependencies). 

The current [solana](https://solana.com) package only provides the `cli` binary. This package adds the following binaries 
- `solana`
- `solana-bench-tps`
- `solana-faucet`
- `solana-gossip`
- `solana-install`
- `solana-keygen`
- `solana-ledger-tool`
- `solana-log-analyzer`
- `solana-net-shaper`
- `solana-sys-tuner`
- `solana-validator`
- `cargo-build-bpf`
- `cargo-test-bpf`
- `solana-dos`
- `solana-install-init`
- `solana-stake-accounts`
- `solana-test-validator`
- `solana-tokens`
- `solana-watchtower`

These packages are helpful if you would like to begin developing [solana](https://solana.com) programs, operating a validator,  RPC node, or contributing to the [solana](https://solana.com) codebase. 

Currently there is already a [solana testnet cli](https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/blockchains/solana) package from @ruuda and @happysalada. Given that the [solana](https://solana.com) codebase is large and there are many associated binaries I created a separate `solana-validator` package. I am very curious to receive feedback if this package should be separated or combined with the prior. 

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/189872
base-commit: 9ac9449a0a50d8daf07b08f46a5b49bc28b045ca
