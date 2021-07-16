From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] pantheon.elementary-files: 4.5.0 -> 6.0.0
Date: Fri, 16 Jul 2021 11:45:35 +0000
Message-ID: <130368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130368
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

See #121847 and https://github.com/elementary/files/releases/tag/6.0.0

~~Though [project README](https://github.com/elementary/files/tree/4429d7bc1f8a96c52bb329778bd96aff1135c55e) says libgranite-dev >= 6.0.0 will be okay to build this, but using `pantheon.granite` 6.0.0 will lead to the same issue in https://github.com/elementary/files/issues/1754, the app builds with `pantheon.granite` 6.1.0, so I guess #130357 needs to be merged before this one can be merged.~~

Now the apps requires `pantheon.granite` 6.1.0, so #130357 needs to be merged before this one can be merged. :-)

To be honest, I have no idea what the file `0001-filechooser-module-hardcode-gsettings-for-nixos.patch` does, but I will still keep part of its change in this PR. Please let me know if I did anything wrong.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130368
base-commit: 1ae6c6e92104ae774c5d7fb763001ea3d470748e
