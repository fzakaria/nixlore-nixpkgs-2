From: "moni-dz" <moni-dz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] win-spice: say yes to all 7z dialogs
Date: Wed, 02 Jun 2021 15:35:39 +0000
Message-ID: <125394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125394
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://hydra.nixos.org/build/143761095

relevant log:
```
Would you like to replace the existing file:
  Path:     ./vdagent_0_7_3_x86/vdagent.exe
  Size:     0 bytes
  Modified: 2021-05-24 22:39:03
with the file from archive:
  Path:     vdagent_0_7_3_x86/vdagent.exe
  Size:     649216 bytes (634 KiB)
  Modified: 2015-03-29 12:22:57
? (Y)es / (N)o / (A)lways / (S)kip all / A(u)to rename all / (Q)uit? 
ERROR:
Unexpected end of input stream
builder for '/nix/store/i0fa7cwp6vhfvdz8gcjpja39403ajxfb-win-spice-0.11.drv' failed with exit code 2
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125394
base-commit: bf00839d045cde8c95239a424d36f5ac0af6b9fd
