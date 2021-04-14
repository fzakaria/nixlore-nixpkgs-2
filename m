From: "heavyrain266" <heavyrain266@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] river: init at unstable-2021-04-08
Date: Wed, 14 Apr 2021 03:08:40 +0000
Message-ID: <119387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119387
X-GitHub-Login: heavyrain266
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Hi, I just wanted to add new Wayland Compositor into master branch, it's quite popular but just saw that a lot of people have problems with building/installing it on nixos. I have tested this derivation by building it through selhosted hydra, locally on nixos with nix-build and on non-nixos distribution locally and from own channel. I'm not sure about versioning in commit message since they doesn't provide any github releases yet.

Here is github page for this package https://github.com/ifreund/river

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119387
base-commit: 55ac7d4580c9ab67848c98cb9519317a1cc399c8
