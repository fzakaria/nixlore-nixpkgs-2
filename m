From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dhall-json, dhall-lsp-server, dhall-yaml: unmark as broken
Date: Tue, 12 Jan 2021 17:09:09 +0000
Message-ID: <109126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109126
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Several dhall-related packages are marked as broken, but appear to be building correctly (tested on NixOS).

**Update**: `dhall-yaml` fails to build on macOS; does this mean it should still be "broken" (even though it builds on NixOS)?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/109126
base-commit: af3814d7f44d2ff9f734ad88cda3c93235176fd4
