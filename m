From: "bobismijnnaam" <bobismijnnaam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aspectj: 1.5.2 -> 1.9.6
Date: Mon, 24 Aug 2020 21:29:16 +0000
Message-ID: <96209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96209
X-GitHub-Login: bobismijnnaam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The package version was quite behind the current stable release. Also, as discussed on the mailing list (see [here](https://www.eclipse.org/lists/aspectj-dev/msg03311.html)), the url is now pointed at the github project release because the previous eclipse archive link was not kept up-to-date anymore.

I have tested the new version with [Larva runtime verification](https://github.com/ccol002/larva-rv-tool) tool and there were no problems.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions (Ubuntu)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/96209
base-commit: 25e1ebbe0f3a6e9e0f4b9f1a80007c65b0942900
