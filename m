From: "vojta001" <vojta001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] mirage: 0.6.4 -> 0.7.0
Date: Fri, 05 Mar 2021 13:59:03 +0000
Message-ID: <115189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115189
X-GitHub-Login: vojta001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update Mirage to 0.7.0.  To make this work, matrix-nio has to be updated as well, but I am struggling to do it (they began using Tox). Could you @tilpner, @emilazy and @symphorien, the maintainers of matrix-nio, have a look at it? Mirage can be built ATM, but does not work.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115189
base-commit: d075aab0ed97292c68917c31fd3c7c3127e8161a
