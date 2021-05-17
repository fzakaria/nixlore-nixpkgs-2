From: "svavs" <svavs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mfcj430w-cupswrapper: init at 3.0.0-1
Date: Mon, 17 May 2021 00:21:22 +0000
Message-ID: <123305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123305
X-GitHub-Login: svavs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
 The printer Brother MFC-J430W is not recognized by default (gutenprint, brgenml1cupswrapper, brgenml1lpr). Requires official drivers.

###### Things done
This change allows to install the official Brother driver and CUPS wrapper through services.printing.drivers.

- [x ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ x] Ensured that relevant documentation is up to date
- [ x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/123305
base-commit: 713b8c1531c98bf9c4bbbb491ada71b84a61759b
