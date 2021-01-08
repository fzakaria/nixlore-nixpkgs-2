From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/3]_osmium-tool:_1.12.1_=E2=86=92_1.13.0,_libosmium:_2.?= =?utf-8?q?15.6_=E2=86=92_2.16.0,_pyosmium:_3.0.1_=E2=86=92_3.1.0?=
Date: Fri, 08 Jan 2021 21:08:50 +0000
Message-ID: <108813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108813
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
* osmium-tool: [1.13.0 changelog](https://github.com/osmcode/osmium-tool/releases/tag/v1.13.0)
  * > Now depends on **libosmium 2.16.0** or greater
  * > Has support for PBF **lz4** compression which is enabled by default if the library is found
* libosmium: [2.16.0 changelog](https://github.com/osmcode/libosmium/releases/tag/v2.16.0)
  * Add `-DINSTALL_GDALCPP:BOOL=ON` cmake flag to install `gdalcpp.hpp`
* pyosmium: [3.1.0 changelog](https://github.com/osmcode/pyosmium/releases/tag/v3.1.0)

###### Things done
- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
  - osm2pgsql
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108813
base-commit: a091507c9808c43e584f800f33738967fe6089fc
