From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] ocamlPackages.git: 3.3.0 -> 3.3.2; decompress: 1.2.0 -> 1.3.0; duff: 0.3 -> 0.4; and related updates
Date: Mon, 15 Mar 2021 23:08:34 +0000
Message-ID: <116486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116486
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

* <https://github.com/mirage/ocaml-git/releases/tag/3.3.1>
* <https://github.com/mirage/ocaml-git/releases/tag/3.3.2>
* <https://github.com/mirage/ocaml-git/releases/tag/carton-v0.2.0>
* <https://github.com/mirage/ocaml-git/releases/tag/carton-v0.4.0>
* <https://github.com/mirage/duff/releases/tag/v0.4>
* <https://github.com/dinosaure/hxd/releases/tag/v0.3.0>
* <https://github.com/dinosaure/hxd/releases/tag/v0.3.1>
* <https://github.com/mirage/decompress/releases/tag/v1.3.0>

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/116486
base-commit: 9996cb48d030e91aa77cd9d19174f5e12685183b
