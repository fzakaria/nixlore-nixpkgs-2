From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.09] python3Packages.pyhaversion: add missing semantic-version
Date: Mon, 19 Oct 2020 02:14:24 +0000
Message-ID: <101047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101047
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 92bf2d7c03f0d93334b229e612f9f365a7db72b2)

###### Motivation for this change

ZHF: #97479
backport of #97578

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip -b release-20.09"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
  - (there are none)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
  - :x: `meta.license` is not set
  - :thinking: a verb seems to be missing in `meta.description`:
    > A python module to the newest version number of Home Assistant

    although that [matches the upstream README](https://github.com/ludeeus/pyhaversion/blob/3.3.0/README.md#pyhaversion-), it should maybe be
    > A python module to __determine__ the newest version number of Home Assistant

    or similar?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101047
base-commit: fc8ed1f7c698886178ac82b0837f529a4570ac19
