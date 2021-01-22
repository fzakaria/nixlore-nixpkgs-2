From: "starcraft66" <starcraft66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] multimc: Update to latest development build
Date: Fri, 22 Jan 2021 06:15:17 +0000
Message-ID: <110439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110439
X-GitHub-Login: starcraft66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I encountered a serious issue preventing me from playing Minecraft version 1.12.2 due to missing GL libraries.

###### Things done
This PR fixes a few things regarding MultiMC.

Added libGL to libpath to fix launching old versions of Minecraft which previously caused a library error.

I also updated to the latest development build because MultiMC hasn't cut a release in years and the newest versions have support for important new features like running Feed The Beast packs released on their new launcher.

I also added myself to the maintainers of the package since I play Minecraft frequently and will push fixes if anything breaks.

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/110439
base-commit: f2c88014c8cc7b93be871248747e17528da2b3bf
