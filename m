From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] vnstat: 2.6 -> 2.7
Date: Wed, 19 May 2021 09:43:19 +0000
Message-ID: <123655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123655
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
i use it, the monthly figure stopped updating, i tried out the latest release, this didn't help
but now i have an update around...
and there seems to be some new features someone may want to use
https://github.com/vergoh/vnstat/releases/tag/v2.7

###### Things done

change to fetchFromGitHub
use latest version
and set myself as a maintainer

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - `/nix/store/8bp2c0pan8wx39d8pvja4c2ihmy04dk1-vnstat-2.6	   51285536`
  - `/nix/store/xfm3c7gnhiinjjysvw6dirw9gl0fxys3-vnstat-2.7	   51313800`
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123655
base-commit: 7013a0f2791da4c38c7e6f56d48139aeb344991b
