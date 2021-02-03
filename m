From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ankisyncd: 2.1.0 -> 2.2.0
Date: Wed, 03 Feb 2021 13:37:21 +0000
Message-ID: <111755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111755
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Currently ankisyncd uses the [tsudoko/anki-sync-server repository](https://github.com/tsudoko/anki-sync-server) which does not appear to maintained. The repository [ankicommunity/anki-sync-server](https://github.com/ankicommunity/anki-sync-server/) is actively maintained. In [this comment](https://github.com/ankicommunity/anki-sync-server/issues/33#issuecomment-711421178) the maintainer goes over the history of the repo and its connection to the original from dsnopek, and the fork from tsudoku.

See #107526

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111755
base-commit: a9ad537c11dd394e90311a35d6c7ba3e0d1c4064
