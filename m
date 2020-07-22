From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pythonPackages.pystray: 0.15.0 -> 0.16.0
Date: Wed, 22 Jul 2020 08:41:25 +0000
Message-ID: <93628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93628
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

New release https://github.com/moses-palmer/pystray/releases/tag/v0.16.0

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
```
4 packages updated:
jellyfin-mpv-shim python27Packages.pystray (0.15.0 → 0.16.0) python37Packages.pystray (0.15.0 → 0.16.0) python38Packages.pystray (0.15.0 → 0.16.0)

4 packages built:
jellyfin-mpv-shim python27Packages.pystray python37Packages.pystray python38Packages.pystray
```
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/rj6158nfn75byd49pznqmw2sqvkp5pwq-python3.8-pystray-0.15.0	  129790840
/nix/store/9b7cg0xnzy4swjydnp7dhvb31drzpbmw-python3.8-pystray-0.16.0	  129801328
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/93628
base-commit: e6b2930cf645b0d78d654d294bcdc5611366f86b
