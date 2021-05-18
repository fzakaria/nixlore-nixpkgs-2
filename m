From: "jack-michaud" <jack-michaud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] betterlockscreen: 3.0.1 -> 3.1.0
Date: Tue, 18 May 2021 06:02:08 +0000
Message-ID: <123457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123457
X-GitHub-Login: jack-michaud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Updates to latest version that has some bugfixes. A big one for _me_ is that the screen no longer flashes white when locking. 

[Changes introduced (diff)](https://github.com/pavanjadhaw/betterlockscreen/compare/3.0.1...3.1.0)

###### Things done
Note: new version of betterlockscreen [uses i3lock-color directly](https://github.com/pavanjadhaw/betterlockscreen/blob/master/betterlockscreen#L90), so the relevant patch was removed.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123457
base-commit: 0f26006423d52b42994bde1c9db8ea51ff643bf7
