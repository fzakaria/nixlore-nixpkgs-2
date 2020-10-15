From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3.pkgs.osmpythontools: 0.2.6 -> 0.2.8
Date: Thu, 15 Oct 2020 23:41:38 +0000
Message-ID: <100661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100661
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

upstream release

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

##### Note on tests

Since mocnik-science/osm-python-tools@e07ce69c6e3f9efbce4a8590048f0976cf1e17ae, the GitHub repo actually contains automated tests, but

- releases currently aren't tagged on that repo (mocnik-science/osm-python-tools#25), so we have to either continue to take them from PyPI, or guess the release's commit ID
- the tests call the actual external services, thus being slow and impure

so for now, I think it's best to not include them in the build of the Nixpkgs derivation.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/100661
base-commit: c4679aac6f13c39fc73a49aac0ffc8b7c1177798
