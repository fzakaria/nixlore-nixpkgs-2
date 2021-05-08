From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pytest-ordering: mark as broken
Date: Sat, 08 May 2021 23:07:05 +0000
Message-ID: <122264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122264
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
* https://nix-cache.s3.amazonaws.com/log/0zm7d1929ar59bghi7s5pa3iyga5hhwq-python3.9-pytest-ordering-unstable-2019-06-19.drv
* https://nix-cache.s3.amazonaws.com/log/0x5jdp5gnzvlaps1ipm6cxjvrpq7z1gj-python3.8-pytest-ordering-unstable-2019-06-19.drv
* hasn't been updated in 2 years: https://github.com/ftobia/pytest-ordering
* nixpkgs already contains a comment about how this package is unmaintained and broken: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/ipfshttpclient/default.nix#L59
* no dependencies in nixpkgs

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122264
base-commit: 3a9d159ed1b41ca18523b2c95c7edb3845c1b411
