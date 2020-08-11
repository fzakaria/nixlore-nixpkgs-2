From: "r-k-b" <r-k-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jetbrains: update
Date: Tue, 11 Aug 2020 03:58:26 +0000
Message-ID: <95132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95132
X-GitHub-Login: r-k-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used ./update.pl, no other changes.
Based on the previous update, #92949.

- clion: 2020.1.2 -> 2020.2
- datagrip: 2020.1.5 -> 2020.2
- goland: 2020.1.4 -> 2020.2.1
- idea-community: 2020.1.3 -> 2020.2
- idea-ultimate: 2020.1.3 -> 2020.2
- mps: 2020.1.2 -> 2020.1.3
- phpstorm: 2020.1.3 -> 2020.2
- pycharm-community: 2020.1.3 -> 2020.2
- pycharm-professional: 2020.1.3 -> 2020.2
- ruby-mine: 2020.1.3 -> 2020.2
- webstorm: 2020.1.3 -> 2020.2

###### Motivation for this change

To remove the "Update Available" notification, for a little while.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95132
base-commit: d6a445fe821052861b379d9b6c02d21623c25464
