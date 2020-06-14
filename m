From: "nilp0inter" <nilp0inter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wiimms-iso-tools: init at 3.02a
Date: Sun, 14 Jun 2020 11:42:53 +0000
Message-ID: <90324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90324
X-GitHub-Login: nilp0inter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I'd like to use WIT to manage my Wii and GameCube backups from my NixOS box.

###### Things done
Packaged using `mkDerivation`. I had to patch the sources because is not using standard autotools configure and is trying to install to hard-coded paths.

I tested it under Linux only but it should build well under MacOs given that the author have binaries available for that platform in their website.

Please note that although the version seems to be marked as *alpha*, it is the latest stable version that has been available for more than a year.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [X] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/90324
base-commit: 63d375fbdb420dff0680c84a9ee70b1f75eededf
