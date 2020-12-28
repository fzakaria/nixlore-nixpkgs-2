From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] fishPlugins: create scope and add some plugins
Date: Mon, 28 Dec 2020 20:36:19 +0000
Message-ID: <107834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107834
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This bootstraps the fishPlugins scope and build tools for packaging plugins for the fish shell.

Two plugin packages are added:
* [fishtape](https://github.com/jorgebucaran/fishtape): a TAP-based test runner for Fish, often used to test fish plugins,
* [pure](https://github.com/rafaelrinaldi/pure): a pretty, minimal and fast Fish prompt, ported from zsh


###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).


###### Poking people

CC'ing the most recent committers on the fish module and package as they might be interested in this PR:
* @cole-h
* @gebner
* @adisbladis
* @bouk
* @xaverdh
* @rnhmjoj
* @hyperfekt

---
GitHub: https://github.com/NixOS/nixpkgs/pull/107834
base-commit: 5a92a9ce32819700a4ebf91ddc741a96be8e4a94
