From: "AdrianKoshka" <AdrianKoshka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] open-vm-tools: add aarch64-linux to platforms
Date: Mon, 12 Jul 2021 00:11:53 +0000
Message-ID: <129981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129981
X-GitHub-Login: AdrianKoshka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Seeing as there is a [aarch64 VMware ESXi fling](https://flings.vmware.com/esxi-arm-edition), I thought adding platform support for open-vm-tools for aarch64-linux nixOS users would be appreciated. P.S.: I don't currently have a system with VMware ESXi for aarch64 installed, so I wasn't able to test the binaries, but I could do this if required.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129981
base-commit: d8f8f31af9d77a48220e4e8a301d1e79774cb7d2
