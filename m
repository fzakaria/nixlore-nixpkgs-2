From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] smos: init at 0.1.0
Date: Tue, 06 Oct 2020 09:54:38 +0000
Message-ID: <99713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99713
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wrote smos at
https://github.com/NorfairKing/smos
and I use it on NixOS so I know that this works.

The zip file that's being downloaded is the zipped-up version for a nix-expression at `https://github.com/NorfairKing/smos/blob/development/ci.nix` attribute `release-static`.
These are static executables, so they should have no runtime dependencies.
The zip file also contains `bash`, `zsh` and `fish`  completions, as well as a new `mime` type` and a `.desktop` file.

Some questions:

- Should I import the nix file in the smos repo instead?
- There is a module at https://github.com/NorfairKing/smos/blob/development/nix/module.nix, can I somehow add it to nixpkgs without moving it out of the smos repo?
- Same question for the home manager module at https://github.com/NorfairKing/smos/blob/development/nix/program.nix

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/99713
base-commit: 9af82c3addd3ed35edcaf42f640aa962d1fcad12
