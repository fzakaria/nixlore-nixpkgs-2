From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] oneko: 1.2.sakura.5 -> 1.2.hanami.6, and change upstream
Date: Thu, 27 May 2021 09:45:10 +0000
Message-ID: <124579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124579
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
As of approximately a year ago, I am the upstream maintainer of Oneko. The previous version was released in 1999. Per the README, every version has been by a different maintainer. I did attempt to contact the previous one, but since there was no response, I think it's entirely in the spirit of the project to consider my version the latest. I like to think of it as similar to those piles of stones, where each hiker who passes adds one more.

###### Things done
Update Oneko to version 1.2.hanami.6. Add myself as a second nixpkgs maintainer for it.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124579
base-commit: 19acfe38282f6121bdcc2cfe0648d58ea6415801
