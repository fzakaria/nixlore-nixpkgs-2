From: "syberant" <syberant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dwm: add conf option
Date: Tue, 28 Jul 2020 23:31:34 +0000
Message-ID: <94115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94115
X-GitHub-Login: syberant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This allows a user to set the config file, it's based on the [st derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/st/default.nix) but also allows derivations and paths in a straightforward way.

For reference: There has been one previous issue (#44300) about adding this but that ended with someone using their own fork and thus not needing this functionality anymore.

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

**Edited:** Linked issue.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94115
base-commit: 5ae739c10e61e2b5c0a3506ce9b7accd1d0d8693
