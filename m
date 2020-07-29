From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] sile: 0.10.4 -> 0.10.9
Date: Wed, 29 Jul 2020 12:00:47 +0000
Message-ID: <94168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94168
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

After trying to help upstream maintainer update their baby on our end at #92152 which failed to many CI tests, I wanted it to be done at the best possible manner, from scratch.

###### Things done

- [x] Reformatted the expression so future changes will be reviewed more easily (https://github.com/NixOS/nixpkgs/commit/251d104c2e4b8ca798b2606ba4ee5b9aa6d48289).
- [x] Added @alerque itself as part of our maintainers team. Although they don't use NixOS (at the moment :wink:), [they'd like](https://github.com/NixOS/nixpkgs/pull/92152#issuecomment-655445891) to stay connected and be notified by ofborg for updates whether it's them or someone else updating sile. @alerque see https://github.com/NixOS/nixpkgs/commit/06d476ec1c69e59d6e22353882510c8c0b526725 .
- [x] Added myself as maintainer of sile as well.
- [x] Updated version and added more outputs to reduce closure size and cleaned up some outdated hooks.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94168
base-commit: 4667d7b50d7eb305333dc18e24772aef6fa47cfd
