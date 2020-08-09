From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] evolution: 3.36.4 -> 3.36.5
Date: Sun, 09 Aug 2020 12:53:04 +0000
Message-ID: <95004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95004
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Version bump

Changelog:
```
Evolution 3.36.5 2020-08-07
---------------------------

Bug Fixes:
	I#895 - "Time" portion of calendar entries not scaling with font (Stefan Paul Noack)
	I#1017 - ECompEditor: Error when save-only (all instances) of a recurring event (Milan Crha)
	I#1027 - Calendar: SEQUENCE not changed when modifying All Instances (Milan Crha)
	I#1034 - Calendar: Event non-libical time zone reset to UTC on edit (Milan Crha)

Miscellaneous:
	EContactEditor: Other mailing address has stored incorrect address label (Milan Crha)
	help: Mailing List filter criterion checks numerous mail headers (Andre Klapper)

Translations:
	Jordi Mas (ca)
	Jwtiyar Nariman (ckb)
	Yuri Chornoivan (uk)

```
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/95004
base-commit: a5d6a46776a2edebc558f2dd92845b592f18f155
