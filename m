From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP Adding Yugabyte DB.
Date: Sat, 30 Jan 2021 18:11:59 +0000
Message-ID: <111337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111337
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't get it to build but am pushing the WIP.

Other (incompletely) packaged things for people searching:

pkgs/development/libraries/cds/default.nix            |  26 +++++++++++++++
 pkgs/development/libraries/crcutil/default.nix        |  41 +++++++++++++++++++++++
 pkgs/development/libraries/crypt_blowfish/default.nix |  31 +++++++++++++++++
 pkgs/development/libraries/squeasel/default.nix       |  42 +++++++++++++++++++++++
 pkgs/servers/sql/yugabyte/default.nix                 | 117 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/111337
base-commit: 767fc0538aca41de6831f37c4b2baf3a8c2cbc8c
