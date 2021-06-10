From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] electron-mail: init at 4.12.2
Date: Thu, 10 Jun 2021 18:24:16 +0000
Message-ID: <126523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126523
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/vladimiry/ElectronMail

Tested on x86_64 as that is the only supported architecture by the prebuilt upstream packages. Eventually the package could be updated to build the electron app. 

I tested it on sway desktop environment with 'waybar' as my desktop status bar. This is notable as it seems to be one of the few status bars that has issues displaying some tray icons which is an issue as this package defaults to closing & opening minimized. I think this is a very small edge case that user's can manually fix by editing ~/.config/electron-mail/config.json - I mostly just want to document this issue. 

A future update could expose some settings in config.js & hopefully allow setting the master key. It could change the default behavior to not minimize to avoid the issue mentioned above.

Since this is a new package it should be backported to stable.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126523
base-commit: e14843556cb4ed2286c6752a32abf85beec0e19c
