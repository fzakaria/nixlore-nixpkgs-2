From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_pythonPackages.fonttools:_4.14.0_=E2=86=92_4.18.2?=
Date: Sat, 14 Nov 2020 16:17:42 +0000
Message-ID: <103818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103818
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* <https://github.com/fonttools/fonttools/releases/tag/4.18.2>
* <https://github.com/fonttools/fonttools/releases/tag/4.18.1>
* <https://github.com/fonttools/fonttools/releases/tag/4.18.0>
* <https://github.com/fonttools/fonttools/releases/tag/4.17.1>
* <https://github.com/fonttools/fonttools/releases/tag/4.17.0>
* <https://github.com/fonttools/fonttools/releases/tag/4.16.1>
* <https://github.com/fonttools/fonttools/releases/tag/4.16.0>
* <https://github.com/fonttools/fonttools/releases/tag/4.15.0>

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/103818
base-commit: 3bc15cbb5524a5607c842a7a1acc494e5729f697
