From: "braunse" <braunse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gogs: 0.11.91 -> 0.12.3
Date: Thu, 29 Oct 2020 15:33:33 +0000
Message-ID: <102061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102061
X-GitHub-Login: braunse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Upstream release: https://github.com/gogs/gogs/releases/tag/v0.12.3
FIxes:
 * https://nvd.nist.gov/vuln/detail/CVE-2020-15867
 * https://nvd.nist.gov/vuln/detail/CVE-2020-14958
 * https://nvd.nist.gov/vuln/detail/CVE-2020-9329
 * https://nvd.nist.gov/vuln/detail/CVE-2018-15178

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/102061
base-commit: 2d07844281ea1d00a963384e4cf037b179fbd175
