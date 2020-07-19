From: "ndarwincorn" <ndarwincorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] vim-plugins: add 13 plugins
Date: Sun, 19 Jul 2020 00:07:46 +0000
Message-ID: <93449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93449
X-GitHub-Login: ndarwincorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Migrated my init.nvim to nix/home-manager and realized how many of the plugins I use are missing.

###### Things done

Ran the following command: `update.py --add "dmix/elvish.vim" ... --add "yuki-ycino/ncm2-dictionary"`

Added overrides for dependencies for `ncm2-neoinclude`, `ncm2-neosnippet`, `ncm2-syntax`.

Built/installed them by sourcing my local nixpkgs repo.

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93449
base-commit: 903a0cac04a10ca50ca461e2fad127d05b7f1419
