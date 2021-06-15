From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fonttosfnt: 1.2.1 -> 1.2.2
Date: Tue, 15 Jun 2021 03:10:54 +0000
Message-ID: <126906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126906
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.x.org/archives/xorg-announce/2021-June/003093.html

The reason I'm updating so quickly (and [*abusively coerced*](https://gitlab.freedesktop.org/xorg/app/fonttosfnt/-/merge_requests/11#note_958133) upstream into releasing) is that I want to replace `fontforge` with `fonttosfnt` in the derivation for `dina-font`, now that all spacing bugs seem to be fixed.

Sorry about the large diff for `tarballs.list`, it seems like the last commit introduced its own formatting (@lourkeur, maybe you need to tell your formatter to ignore generated files?).

@rnhmjoj @TredwellGit

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

Tested on at least one font.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/126906
base-commit: 4b7c8d538e1aed2bc30b6e7eb1cbd96063ad4132
