From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] maxima: 5.42.2 -> 5.44.0
Date: Thu, 05 Nov 2020 05:37:42 +0000
Message-ID: <102861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102861
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This change updates Maxima to the latest release. The change logs for [5.43](https://sourceforge.net/p/maxima/code/ci/master/tree/ChangeLog-5.43.md) and [5.44](https://sourceforge.net/p/maxima/code/ci/master/tree/ChangeLog-5.44.md) are available.
```shell
$ nix path-info -S nixpkgs#maxima
/nix/store/n3j4fqwypjayckkkjvc7akw4hilagj41-maxima-5.42.2         275446544
$ nix path-info -S ./result
/nix/store/nf8i698s6dhv0z9dp8aph92rgyd0hbd1-maxima-5.44.0         278350072
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102861
base-commit: 169131389b2007d98d66a272df734c4a07f0ae15
