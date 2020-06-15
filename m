From: "Pablo1107" <Pablo1107@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] luaPackages.ldbus: init at scm-0
Date: Mon, 15 Jun 2020 22:33:35 +0000
Message-ID: <90542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90542
X-GitHub-Login: Pablo1107
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This adds `ldbus`, a Lua library to use dbus. Note that the last version is 3 years old, but it's used by some AwesomeWM widgets, so it might be useful to have.

I use it for a bluetooth widget on awesome and it works well.

Related issue: #90532
cc @teto

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90542
base-commit: c62d060648bb19ecde4c85ead94c49112d50448f
