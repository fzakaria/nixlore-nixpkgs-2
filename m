From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.licenses: add Parity-7.0.0 license
Date: Wed, 18 Nov 2020 02:53:45 +0000
Message-ID: <104118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104118
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Adds Parity-7.0.0 which was recently added to SPDX over at [spdx/license-list-XML#949](https://github.com/spdx/license-list-XML/pull/949).

See https://paritylicense.com for more information.

###### Things done

  * [ ]  Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
  * Built on platform(s)
     * [ ]  NixOS
     * [ ]  macOS
     * [ ]  other Linux distributions
  * [ ]  Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  * [ ]  Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
  * [ ]  Tested execution of all binary files (usually in `./result/bin/`)
  * [ ]  Determined the impact on package closure size (by running `nix path-info -S` before and after)
  * [x]  Ensured that relevant documentation is up to date
  * [x]  Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/104118
base-commit: 52d3cc44385384a64ed39af7bdb13a5620e07568
