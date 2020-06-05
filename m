From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] powershell: actually run the install check
Date: Fri, 05 Jun 2020 22:01:25 +0000
Message-ID: <89569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89569
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
i almost made this mistake, found it while grepping for the manual
(the manual keeps saying `the installCheck phase`, not sure if that should be changed...)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
  - +`0`
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

@jonringer who's line i changed
@yrashk and @SRGOM , the maintainers of this package

---
GitHub: https://github.com/NixOS/nixpkgs/pull/89569
base-commit: 79b919e75b4e24a31a86843d2a492733033485e5
