From: "FabianGD" <FabianGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] hyper: 3.0.2 -> 3.1.2 and fix for desktop files
Date: Mon, 02 Aug 2021 08:59:02 +0000
Message-ID: <132395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132395
X-GitHub-Login: FabianGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I could not open hyper from the Applications menu on Gnome 34, as the executable in the `hyper.desktop` file was pointing to `/opt/Hyper/hyper`.

PS: This is my first-ever PR to nixpkgs, I hope everything is fine. 😄

###### Things done

I fixed the hyper-generated desktop file (coming from the .deb package), as it was not pointing to the correct hyper executable. Updated hyper to the newest version

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions (OpenSUSE Leap 15.3)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132395
base-commit: 268b1dec3251338dc906316600d3d2178683c6b8
