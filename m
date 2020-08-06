From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnomeExtensions.timepp: unstable-2019-03-30 -> unstable-2020-03-15
Date: Thu, 06 Aug 2020 06:24:05 +0000
Message-ID: <94771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94771
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This update is supposed to unbreak the package.

###### Things done

~~I didn't test the extension yet. I'll do it soon.~~

3.32 failed to load with the latest Gnome.

2020-03-15 loads but there seem to be a [bunch of bugs](https://github.com/zagortenay333/timepp__gnome/issues?q=is%3Aopen+is%3Aissue).

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

/nix/store/kx1qhzmpffzpib6ivvbqjvrs1db1v767-gnome-shell-extension-timepp-3.32  35.8M

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94771
base-commit: e31a4679d502cb4ea07236eca8faba1ce1dc67b9
