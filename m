From: "mannahusum" <mannahusum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pianobooster: Fix 'Could not find the Qt platform plugin "xcb" in ""' for
Date: Wed, 02 Dec 2020 07:24:58 +0000
Message-ID: <105663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105663
X-GitHub-Login: mannahusum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Installing and running pianobooster from nixpkgs currently gives the error:
Could not find the Qt platform plugin "xcb" in ""


###### Things done

Fixed mkDerviation according to https://github.com/NixOS/nixpkgs/issues/65399

Just executed it afterwards, and it works

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/105663
base-commit: eef919eb47583d4932dac3ecac0d7bc71f24b645
