From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gollum: add additional dependencies
Date: Tue, 20 Jul 2021 01:04:33 +0000
Message-ID: <130683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130683
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Closes #130131

###### Things done
added the additional renderers
https://github.com/gollum/gollum#markups
there isn't a way to make these optional as far i can see

effect on closure size
```
thesize /nix/store/j3sp2gh63h0jpxjy4y8vx2hwzrkl6h0w-gollum-5.2.1-gems
536K	/nix/store/j3sp2gh63h0jpxjy4y8vx2hwzrkl6h0w-gollum-5.2.1-gems
536K	total
thesize /nix/store/prlg7hffzj53zq6aj9sb4s9hg4k7jq4b-gollum-5.2.1-gems
624K	/nix/store/prlg7hffzj53zq6aj9sb4s9hg4k7jq4b-gollum-5.2.1-gems
624K	total
```
- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Relase notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/130683
base-commit: d55bba14daa28dc4df9014a1f2774cab998b82a4
