From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mfc9140cdn{lpr,cupswrapper}: init
Date: Sun, 06 Jun 2021 01:34:09 +0000
Message-ID: <125890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125890
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There is a printer in a house in which I maintain workstations that people seem to want to print from.
They know nothing of the pains I've gone through to get this working.
But I don't mind too much, they're my family after all.

It's not pretty, and probably not worth it making it more pretty than this.
It works for me, it is probably good enough for the consumption of others.

![image](https://user-images.githubusercontent.com/131599/120909677-b67d3980-c677-11eb-9d3b-3d2b50515633.png)

My motivation to change anything is low. Bite me
Oh and I need this ported to 21.05, can't well run my parents on unstable.

###### Things done

- [x] Wasted hours of my life on printers and cups debug logs
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested on the actual model this driver is for
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125890
base-commit: f052ef14e72033a9b79ce0b791571c5d8870b06d
