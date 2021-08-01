From: "waldyrious" <waldyrious@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] libertinus: 6.9 -> 7.040
Date: Sun, 01 Aug 2021 10:19:01 +0000
Message-ID: <132297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132297
X-GitHub-Login: waldyrious
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides the version bump, the Nix expression was updated to conform to directory structure changes in the archive file, and to add extra documentation files that were not included before.

Also, the short and long descriptions were updated to match the current contents of the project's README.

Finally, the homepage and owner fields were changed to reflect the current location of the project.

/cc @dtzWill who contributed the previous updates (#31461, #46725, #61556 and #62240).

###### Motivation for this change

Update the Libertinus package to the latest version.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132297
base-commit: e55554491df6e7b789d7f3d6a3b354df3575e1c6
