From: "efim" <efim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] wireguard maintenance (Summer of Nix issue 63)
Date: Fri, 13 Aug 2021 12:53:06 +0000
Message-ID: <133763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133763
X-GitHub-Login: efim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Wireguard is a package selected for [Summer of Nix processing](https://github.com/ngi-nix/ngi/issues/63)
Since it is already packaged in nixpkgs [following steps](https://github.com/ngi-nix/summer-of-nix/blob/master/2021/summer-of-nix-2021-workflow.md#what-if-the-application-is-already-packaged) are proposed

###### Things done

Changes in the PR:

Version update for wiregurad-go
Added meta.longDescription for wrieguard-go & wireguard-tools
meta.licence changed to MIT

(other packages of wireguard developers are already up-to date)

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/133763
base-commit: 5fc7992364b278e2aa93914a6adccffefcf2ed67
