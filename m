From: "greizgh" <greizgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sqlx-cli: init at 0.2.0
Date: Tue, 19 Jan 2021 08:01:45 +0000
Message-ID: <109917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109917
X-GitHub-Login: greizgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[sqlx-cli](https://github.com/launchbadge/sqlx/tree/master/sqlx-cli#sqlx-cli) is a development tool used in combination with sqlx library. It handles migrations and offline schema generation.

Checks are skipped because `cargo test` attempts to build all the workspaces, and one is failing.
([It doesn't seem possible for now to specify a cargo flag for tests.](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/default.nix#L247))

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
GitHub: https://github.com/NixOS/nixpkgs/pull/109917
base-commit: 27a42b9ef8dcb6ad1f6ce90a03fa29586ce4645b
