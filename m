From: "fkautz" <fkautz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] purple-matrix: set c compiler to cc, fixes build on osx
Date: Thu, 02 Jul 2020 01:14:26 +0000
Message-ID: <91978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91978
X-GitHub-Login: fkautz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Frederick F. Kautz IV <fkautz@alumni.cmu.edu>

###### Motivation for this change
Fixing pidgin uncovered a build time issue in purple-matrix when building on OSX.

###### Things done

Set the c compiler to the portable name: "cc"

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/91978
base-commit: 109ec6fc252348e9c8603f38ec422b51511e1012
