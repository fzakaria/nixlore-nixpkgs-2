From: "twz123" <twz123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] kubecfg: install shell completions
Date: Thu, 21 Oct 2021 06:50:28 +0000
Message-ID: <142449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142449
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Have shell completions installed.

###### Things done

Added the completions for bash and zsh to postInstall. No fish completion support in kubecfg.

Verified the output:
```
$ ls -la /nix/store/imbf2f4mw4p6pscjdrgqr6w3kjyqiily-kubecfg-0.21.0/share/*/*
/nix/store/imbf2f4mw4p6pscjdrgqr6w3kjyqiily-kubecfg-0.21.0/share/bash-completion/completions:
total 36
dr-xr-xr-x 1 root root    24 Jan  1  1970 .
dr-xr-xr-x 1 root root    22 Jan  1  1970 ..
-r--r--r-- 2 root root 35392 Jan  1  1970 kubecfg.bash

/nix/store/imbf2f4mw4p6pscjdrgqr6w3kjyqiily-kubecfg-0.21.0/share/zsh/site-functions:
total 32
dr-xr-xr-x 1 root root    16 Jan  1  1970 .
dr-xr-xr-x 1 root root    28 Jan  1  1970 ..
-r--r--r-- 2 root root 28814 Jan  1  1970 _kubecfg
```
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/#sec-conf-file))
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [21.11 Release Notes (or backporting 21.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2111-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/142449
base-commit: 2ebdd7a1aa635fad13e78e0fc68d971d043688c9
