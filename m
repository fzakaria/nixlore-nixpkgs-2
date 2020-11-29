From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] perlPackages.CryptPerl: init at 0.34
Date: Sun, 29 Nov 2020 13:06:26 +0000
Message-ID: <105361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105361
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds the `Crypt::Perl` Perl module

dependencies:
perlPackages.SymbolGet: init at 0.10
perlPackages.MathProvablePrime: init at 0.045
perlPackages.CryptFormat: init at 0.10
perlPackages.CallContext: init at 0.03
perlPackages.BytesRandomSecureTiny: init at 1.011

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [X] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- perl530Packages.BytesRandomSecureTiny
- perl530Packages.CallContext
- perl530Packages.CryptFormat
- perl530Packages.CryptPerl
- perl530Packages.MathProvablePrime
- perl530Packages.SymbolGet
- perl532Packages.BytesRandomSecureTiny
- perl532Packages.CallContext
- perl532Packages.CryptFormat
- perl532Packages.CryptPerl
- perl532Packages.MathProvablePrime
- perl532Packages.SymbolGet

Result of `nixpkgs-review` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- perl530Packages.BytesRandomSecureTiny
- perl530Packages.CallContext
- perl530Packages.CryptFormat
- perl530Packages.CryptPerl
- perl530Packages.MathProvablePrime
- perl530Packages.SymbolGet
- perl532Packages.BytesRandomSecureTiny
- perl532Packages.CallContext
- perl532Packages.CryptFormat
- perl532Packages.CryptPerl
- perl532Packages.MathProvablePrime
- perl532Packages.SymbolGet

Tested OK on `linux x64`:
- Sign/verify using `Crypt::Perl::Ed25519::*`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105361
base-commit: 8ee7c2505f9e7019aa69c8a6313e5f2d32a69f27
