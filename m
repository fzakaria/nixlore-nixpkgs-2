From: "dbirks" <dbirks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kapp: 0.36.0 -> 0.37.0
Date: Tue, 01 Jun 2021 16:48:45 +0000
Message-ID: <125255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125255
X-GitHub-Login: dbirks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
New version released: https://github.com/vmware-tanzu/carvel-kapp/releases/tag/v0.37.0

Updated with nix-update, and built with nixpkgs-review.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- kapp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125255
base-commit: 1508c220f98d3166c8b4fda94a409e1c3a11cf79
