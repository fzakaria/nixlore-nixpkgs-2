From: "birlorg" <birlorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] spiped: 1.5.0 -> 1.6.1
Date: Sat, 08 May 2021 20:26:18 +0000
Message-ID: <122237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122237
X-GitHub-Login: birlorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upgrade spiped from 1.5.0 to 1.6.1

This is my first PR to nix, so please let me know if I messed something up!

###### Motivation for this change

upgrade spiped from 1.5.0 to 1.6.1, which is the new stable version per: https://www.tarsnap.com/spiped.html

###### Things done

- [ x ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/122237
base-commit: 6b6537841c3c622bc90926e91797b76899f68f52
