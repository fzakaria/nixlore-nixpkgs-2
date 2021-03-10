From: "JakDar" <JakDar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] robo3t: 1.3.1 -> 1.4.3
Date: Wed, 10 Mar 2021 18:59:58 +0000
Message-ID: <115813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115813
X-GitHub-Login: JakDar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Bumping robo3t. Needed to add curl with gnutls as new  robo3t version needed `libcurl-gnutls.so.4` at startup. 
Replaced old, not working urls (`src`, `icon`) with github ones. 
[Robo3t release](https://github.com/Studio3T/robomongo/releases/tag/v1.4.3)
###### Things done


- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115813
base-commit: d19fe92b88749623c8cb779972ae8a5577454656
