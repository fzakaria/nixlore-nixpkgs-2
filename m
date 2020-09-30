From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kicad: 5.1.6 -> 5.1.7
Date: Wed, 30 Sep 2020 21:56:31 +0000
Message-ID: <99201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99201
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Motivation for this change
new stable release

###### Things done
bump stable version revisions to the latest release  
remove `kicad-ogltest` binary handling since it's no longer in either stable or unstable

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
`/nix/store/hdwswm6pjq1s006qki0h0p5yxdm2hjlx-kicad-small-5.1.6	 1233494248`
`/nix/store/rlr673dp6abqa7s02jx3va3xigcj529j-kicad-small-5.1.7	 1230631960`
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

i believe this does not conflict with any of the open PRs relevant to this package  
(i have other changes to this package that do, which i will PR separately, which is why i'm not bumping kicad-unstable along with this update)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99201
base-commit: e3ac67d42ebc651a6043a9ed3bf136bb3f71f049
