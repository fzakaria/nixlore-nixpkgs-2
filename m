From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildFHSUserEnvBubblewrap: use arrays for constructing argument list
Date: Sun, 20 Sep 2020 15:10:43 +0000
Message-ID: <98325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98325
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is all in all a cleaner way of doing it and prevents issues with spaces in paths

Fixes #97234

###### Motivation for this change

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review pr 98325` [1](https://github.com/Mic92/nixpkgs-review)

  35 packages built:
- Sylk

- android-studio

- androidStudioPackages.beta

- androidStudioPackages.canary

- androidStudioPackages.dev

- deltachat-electron

- devdocs-desktop

- electronplayer

- irccloud

- joplin-desktop

- kodiPlugins.steam-launcher

- ledger-live-desktop

- lutris

- lutris-free

- marktext

- minetime

- molotov

- mycrypto

- notable

- p3x-onenote

- plexamp

- runwayml

- ssb-patchwork

- standardnotes

- station

- steam

- steam-run

- steam-run-native

- steamcmd

- timeular

- tusk

- unityhub

- wootility

- zettlr

- zulip

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98325
base-commit: 3b4b2a828f85ff1de2426c7f58f6883d5351d050
