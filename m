From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] appimageTools: use buildFHSUserEnvBubblewrap
Date: Sat, 05 Sep 2020 21:44:38 +0000
Message-ID: <97264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97264
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the execution of all dependent packages and all of them launch to the same screen as before.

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
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Result of `nixpkgs-review` [1](https://github.com/Mic92/nixpkgs-review)

  24 packages built:
- Sylk

- deltachat-electron

- devdocs-desktop

- electronplayer

- irccloud

- joplin-desktop

- ledger-live-desktop

- marktext

- minetime

- molotov

- mycrypto

- notable

- obsidian

- plexamp

- runwayml

- ssb-patchwork

- standardnotes

- station

- timeular

- tusk

- unityhub

- wootility

- zettlr

- zulip

---
GitHub: https://github.com/NixOS/nixpkgs/pull/97264
base-commit: 4b4ba51af81436d0d70e9567e9cb61a4937c79a3
