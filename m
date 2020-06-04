From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.pytest-rerunfailures: 8.0 -> 9.0
Date: Thu, 04 Jun 2020 23:05:38 +0000
Message-ID: <89514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89514
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes #89508

- bump `pytest-rerunfailures` to 9.0
- drop Python 2.7 support for `pytest-rerunfailures`, because upstream did
- drop Python &le;3.4 support for `pytest-rerunfailures`, because upstream did (in [8.0](https://github.com/pytest-dev/pytest-rerunfailures/blob/9.0/CHANGES.rst#80-2019-11-18) already)
- add myself (@das-g) as maintainer

###### Motivation for this change

- #89508
- upstream release 9.0
  - [release notes](https://github.com/pytest-dev/pytest-rerunfailures/blob/9.0/CHANGES.rst#90-2020-03-18)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
    - (there are none)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
   - (`meta.description` is not capitalized. Should it really?)

---

Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:
- python37Packages.pytest-rerunfailures

- python38Packages.pytest-rerunfailures

- xonsh

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89514
base-commit: 87dc127ce347020a81b08cdfe66912da14e0dc22
