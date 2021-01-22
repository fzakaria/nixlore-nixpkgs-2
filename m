From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cxxopts: init at 2.2.1
Date: Fri, 22 Jan 2021 06:27:18 +0000
Message-ID: <110441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110441
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
cxxopts: init at 2.2.1

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Running on an M1 mac, so I can't virtualize to test under Linux. However, it's a header-only C++ library, and I've enabled tests so hopefully OfBorg will pick up any issues. Packaging was pretty straightforward.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110441
base-commit: e377fa388a014a7e71b08aaf98999e1876b4f4d9
