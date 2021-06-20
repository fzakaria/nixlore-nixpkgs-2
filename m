From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] timedoctor: init at 3.12.12
Date: Sun, 20 Jun 2021 18:28:54 +0000
Message-ID: <127590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127590
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Me and my team use this software on a daily basis,

For a long time (1 year+), not having this package available in Nix was the stopper for me not using NixOS,
so I took the time to wrap it on nixpkgs in order to leave ubuntu behind.

I have been testing its functionality since some weeks ago:
- ![image](https://user-images.githubusercontent.com/47480384/122684437-fd684480-d1ca-11eb-8037-654aa85e39d5.png)
- ![image](https://user-images.githubusercontent.com/47480384/122684442-035e2580-d1cb-11eb-8d86-ba96e3e81cb3.png)

It works perfectly, I think it is time to merge into nixpkgs

Notes:
- Yes, it requires all dependencies specified there, I debugged with patchelf until there were no missing .so

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/127590
base-commit: 7f5807d5af9f6ec2749b2c16302d9bbeed370bbf
