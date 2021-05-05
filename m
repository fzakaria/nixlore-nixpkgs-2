From: "Jake-Gillberg" <Jake-Gillberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] bump R packages
Date: Wed, 05 May 2021 17:00:12 +0000
Message-ID: <121819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121819
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Bump R cran packages

Fixes https://github.com/NixOS/nixpkgs/issues/121808

###### Things done
Followed the steps here: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/r.section.md
after un-applying this manual modification to cran-packages.nix: https://github.com/NixOS/nixpkgs/commit/c4d8bd324f2733d8706e932052bb3f2e50d64ed4#diff-c5bd73865d2247e00b3f9c7114f2a739324a6b69aa6981514ec922f740c25872

Looks like this manual modification isn't needed anymore since the bump of cran bumped arrow to 4.0.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121819
base-commit: 2f6d1c7722113378b470fc4f9c2fcb38a6c1d155
