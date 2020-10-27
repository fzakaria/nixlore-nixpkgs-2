From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] maxima: 5.42.2 -> 5.44.0
Date: Tue, 27 Oct 2020 20:58:27 +0000
Message-ID: <101876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101876
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change updates `maxima` and `maxima-ecl` packages to the latest release. The [change log for Maxima 5.44](https://sourceforge.net/p/maxima/code/ci/master/tree/ChangeLog-5.44.md) and [change log for Maxima 5.43](https://sourceforge.net/p/maxima/code/ci/master/tree/ChangeLog-5.43.md) are available.

Note that `maxima-ecl` now compiles with the default `ecl` due to failures with Maxima 16.1.2. The `sage` package, the only remaining client of the `ecl_16_1_2` package, will also migrate to `ecl` in SageMath 9.2.

Depends on https://github.com/NixOS/nixpkgs/pull/101830.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101876
base-commit: e129f4152222823bdfbae405e68f098b097c256e
