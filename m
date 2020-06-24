From: "svmhdvn" <svmhdvn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/32] haskell: remove obsolete overrides
Date: Wed, 24 Jun 2020 19:36:11 +0000
Message-ID: <91435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91435
X-GitHub-Login: svmhdvn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Removing obsolete overrides listed by https://github.com/NixOS/nixpkgs/issues/86500:
- blank-canvas
- tdigest
- esqueleto
- rank2classes
- HaTeX
- classy-prelude-yesod
- vector
- euler
- snappy-framing
- stm-conduit
- asn1-encoding
- geodetics
- aeson
- lzma
- BNFC
- serversession

Waiting on upstream for PR/hackage push:
- cabal-helper

Non-obsolete overrides
- serialport: can't remove dontCheck because the test suite needs additional arguments

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91435
base-commit: c7cadae1d2bec0b3211109958b01768945326340
