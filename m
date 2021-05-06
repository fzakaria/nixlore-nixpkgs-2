From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] home-assistant: 2021.4.6 -> 2021.5.0
Date: Thu, 06 May 2021 00:31:52 +0000
Message-ID: <121865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121865
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://www.home-assistant.io/blog/2021/05/05/release-20215/

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
```
         Outdated dependencies         
┏━━━━━━━━━━━━━━━┳━━━━━━━━━━━━┳━━━━━━━━┓
┃ Package       ┃ Current    ┃ Wanted ┃
┡━━━━━━━━━━━━━━━╇━━━━━━━━━━━━╇━━━━━━━━┩
│ denonavr      │ 0.9.10     │ 0.10.5 │
│ pydroid-ipcam │ 2021-04-16 │ 0.8    │
│ pyotgw        │ 2021-03-25 │ 1.1b1  │
│ roombapy      │ 1.6.2-1    │ 1.6.3  │
│ sqlalchemy    │ 1.3.23     │ 1.4.11 │
│ surepy        │ 0.5.0      │ 0.6.0  │
└───────────────┴────────────┴────────┘
```
I think we are on top of all of these in other PRs, that I will tackle right after this one.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121865
base-commit: eb21311135a7e1c174b15692c1a922a35387a229
