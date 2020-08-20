From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Thu, 20 Aug 2020 11:57:02 +0000
Message-ID: <95854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Time for attempt number 7 ([!](https://github.com/NixOS/nixpkgs/pulls?q=matrix-appservice-irc)) at getting this in!

This PR:
* Starts with @puffnfresh's #89106
* Updates to the latest version
* Resolves @mweinelt's review comments
* Implements an RFC0042-based configuration approach, with build-time checking against upstream's json-schema
* Adds a comprehensive nixos test, which incidentally greatly increases the nixos test coverage of matrix-synapse

Thanks to all those whose work this is building on. I'd love to be able to use this in 20.09 :)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95854
base-commit: b317137894f6569fe3d5285fcede2f654021114e
