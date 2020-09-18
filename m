From: "titouanco" <titouanco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lazygit: 0.22.1 -> 0.22.8
Date: Fri, 18 Sep 2020 12:06:29 +0000
Message-ID: <98213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98213
X-GitHub-Login: titouanco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Bumped version from `0.22.1` to `0.22.8`
- Switched to `buildGoModule` instead of `buildGoPackage`
- Added `buildFlagsArray`
  - `main.version=${version}` to have the correct version number when doing `lazygit --version` (instead of `version=unversioned`)
  - `main.buildSource=nix` to have `build source=nix` returned when doing `lazygit --version` (instead of `build source=unknown`)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/98213
base-commit: 47ee595790cbe82b36e8bddb0d5bef11c783f127
