From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rtw89: init at 2021-07-03
Date: Mon, 05 Jul 2021 13:05:23 +0000
Message-ID: <129325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129325
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add support for new WiFi chip. (closes #129098)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Tested on my notebook with Realtek 8852AE, the WiFi now works and seems quite stable. Kernel version: 5.12.9-zen1.

I'm not entirely sure about the metadata as this is mainly copied from the existing rtw88 code.
1. I'm not sure if the license information is correct. The rtw88 license information is bsd3 and gpl2 only although I cannot find this information on the GitHub repository. For rtw89, the license is gpl2 and I'm not sure if it is gpl2 only, and whether bsd3 would apply.
2. I'm not sure if I should be the maintainer of this package, I only copied the code from an existing package.
3. The version is written as `unstable-2021-07-03`, similar to the one in rtw88. I'm not sure what is the versioning convention for this.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/129325
base-commit: b04ea508dc55a11233c5142f2df36e9d86651054
