From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixUnstable: 2.4pre20210707_02dd6bb -> 2.4pre20210802_47e96bb
Date: Thu, 05 Aug 2021 06:52:46 +0000
Message-ID: <132739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132739
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The [manual](https://nixos.org/manual/nix/unstable/command-ref/new-cli/nix3-build.html) mentions a `--eval-store`
trying it with the latest version gives
```
error: unrecognised flag '--eval-store'
Try 'nix --help' for more information.
```
On another note, I was trying that option because I wonder how to evaluate a derivation on a remote machine.

So my question is:
- Does the `--eval-store` flag evaluate on another store ? Will it try to build on local first?
- Related question is suppose you get a drv file with `nix eval` how can you build that on another machine ?

Finally I understand that you are very busy, so if you don't have time to answer, no worries!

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
GitHub: https://github.com/NixOS/nixpkgs/pull/132739
base-commit: da490f5dbcf9a30a3bf55f91b4c928a8701c24af
