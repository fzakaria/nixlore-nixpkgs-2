From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_wally-cli:_remove_unnecessary_line_(zsa/wally-cli/p?= =?utf-8?q?ulls/1_has_long_been_m=E2=80=A6?=
Date: Wed, 12 May 2021 13:58:55 +0000
Message-ID: <122730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122730
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
An extra line was in an application `default.nix` waiting for a [PR](https://github.com/zsa/wally-cli/pull/1) to be merged. It was merged ~222 days ago.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [N/A ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

*Note* I didn't know how to build this one package alone without using flakes (I ran `nix build '.#legacyPackages.x86_64-linux.wally-cli'`). If someone could tell me how to test the build of this package with `nix-build` (traditional way) I'd really appreciate it.

Thanks!

@spacekookie @r-burns

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122730
base-commit: 8bc4cb7a2e26faefbfbeaf033530fcadbb4c2771
