From: "hongchangwu" <hongchangwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dot-merlin-reader: init at 3.4.0
Date: Thu, 24 Sep 2020 00:41:44 +0000
Message-ID: <98603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98603
X-GitHub-Login: hongchangwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`dot-merlin-reader` is a new dependency for `merlin` 3.4.0 (which I plan to do in a separate PR). It serves as an external config provider for `merlin`. The intention is that future versions of `merlin` will be able to source config from different providers (e.g., `dune`).

Reference PRs:
- [Merlin change](https://github.com/ocaml/merlin/pull/1123)
- [Dune change](https://github.com/ocaml/dune/pull/3395)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions: Ubuntu
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98603
base-commit: 6b0794caa5b73704080d91aa2b16111159d1e120
