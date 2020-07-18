From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] scons: 4.0.0 -> 4.0.1
Date: Sat, 18 Jul 2020 12:44:05 +0000
Message-ID: <93415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93415
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

`nixpkgs-review` result (failures are unrelated):
```
17 package updated:
bombono d1x-rebirth-full d2x-rebirth-full dxx-rebirth dxx-rebirth dxx-rebirth endless-sky fceux-unstable gambatte godot goxel hammer-e7aa734 mariadb-galera rmlint scons (4.0.0 → 4.0.1) the-powder-toy xsettingsd

2 package failed to build:
d1x-rebirth-full d2x-rebirth-full

13 package built:
bombono d1x_rebirth endless-sky fceux gambatte godot goxel hammer mariadb-galera rmlint scons the-powder-toy xsettingsd
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/93415
base-commit: 5b14758d314b4644fb1b1235a94711d596cc5bcb
