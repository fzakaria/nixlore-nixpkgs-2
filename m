From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] btlejack: init at 2.0.0
Date: Thu, 02 Jul 2020 13:18:57 +0000
Message-ID: <92045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92045
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This PR adds the [btlejack](https://github.com/virtualabs/btlejack) tool ~~with its dependencies and transitive dependencies:~~

- ~~[halo](https://github.com/manrajgrover/halo)~~
- ~~[cursor](https://github.com/GijsTimmers/cursor)~~
- ~~[spinners](https://github.com/manrajgrover/py-spinners)~~
- ~~[log-symbols](https://github.com/manrajgrover/py-log-symbols)~~

__Edit:__ The dependencies were added in the meantime.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/92045
base-commit: d7c4ca2de61c27ccc34a0c8f63313c2f02965894
