From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ansible: 2.9.11 -> 2.9.12; 2.8.13 -> 2.8.14
Date: Tue, 11 Aug 2020 15:59:55 +0000
Message-ID: <95193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95193
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Ansible updates.

- https://github.com/ansible/ansible/blob/v2.9.12/changelogs/CHANGELOG-v2.9.rst#v2-9-12
- https://github.com/ansible/ansible/blob/v2.8.14/changelogs/CHANGELOG-v2.8.rst#v2-8-14

Fixes CVE-2020-14332, CVE-2020-1736, CVE-2020-14330 and CVE-2019-14846

CVE Descriptions are not out yet, so I'm not sure where ansible 2.7 stands. It has not had a release so far, but it should have security support until 2.10 gets released.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/95193
base-commit: 2807aa9672e7182a3a60f6dd41c77b6e6c775368
