From: "kimat" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xmrig: 6.6.1 -> 6.12.1
Date: Sat, 22 May 2021 13:30:34 +0000
Message-ID: <124028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124028
X-GitHub-Login: kimat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

[CHANGELOG](https://github.com/xmrig/xmrig/blob/master/CHANGELOG.md#v6121)
```
[nix-shell:~/.cache/nixpkgs-review/pr-124028]$ ./results/xmrig/bin/xmrig --version
XMRig 6.12.1
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/124028
base-commit: 32faecd2dc287c0f4bfcb87a097caa54cae1d798
