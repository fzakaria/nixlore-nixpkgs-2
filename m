From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] evolution: 3.36.3 -> 3.36.4
Date: Fri, 03 Jul 2020 18:08:29 +0000
Message-ID: <92199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92199
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Version bump for evolution.
```
Evolution 3.36.4 2020-07-03
---------------------------

Bug Fixes:
	I#963 - Composer: New message can incorrectly keep selected default account (Milan Crha)
	I#969 - Workaround freeze on drag of message over composer body (Milan Crha)
	I#979 - Undeletable empty item in folder list (Milan Crha)
	I#982 - 'Message contains'-search broken in 3.36.3 (Milan Crha)
	I#985 - Ensure 16px online/offline icon height in the status bar (Milan Crha)

Translations:
	Matej Urbančič (sl)
	Baurzhan Muftakhidinov (kk)
	Yuri Chornoivan (uk)
	Charles Monzat (fr)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/92199
base-commit: 1984414d8c59c08538a30bb9111ea604b1265a4e
