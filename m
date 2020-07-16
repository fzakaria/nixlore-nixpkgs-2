From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] protonvpn-gui: init at 2.1.1
Date: Thu, 16 Jul 2020 14:57:04 +0000
Message-ID: <93276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93276
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Package `protonvpn-gui`, so i can have nice graphical interface and tray to connect to vpn.

###### Things done

This pull request does the following three things:

- Rename `protonvpn-cli-ng` to `protonvpn-cli`, as was renamed upstream https://github.com/protonvpn/protonvpn-cli-ng now points to https://github.com/ProtonVPN/linux-cli also add alias for old attribute name.
- Package `protonvpn-gui`

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

See also https://github.com/NixOS/nixpkgs/issues/93478 regarding the naming

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93276
base-commit: a8546a078df91b2fa3a37395698a7224e35408bb
