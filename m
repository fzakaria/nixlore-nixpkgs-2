From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.09] python3Packages.scrapy-fake-useragent: fix license
Date: Wed, 21 Oct 2020 20:28:27 +0000
Message-ID: <101282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101282
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 44465f606ee0e32947509b38940a61ff761c94ec)

###### Motivation for this change

backport of PR #101278

Upstream changed to MIT with alecxe/scrapy-fake-useragent@0ea7614 (so with Version 1.4.0, it seems), but looks like it got overlooked in b5d6f771c2636933757d85aeddc4992dc977bdbe, which entered `master` (before branch-off of `release-20.09`) as part of PR #95609.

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
  - [x] `meta.description` is capitalized
  - [x] `meta.description` doesn't start with the package name
  - [x] `meta.description` doesn't have a period at the end
  - [x] `meta.license` is set and fits the upstream license
  - [ ] `meta.maintainers` is set

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101282
base-commit: 3870956dc14c0350dfb15b7b9a880286cd8883fc
