From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jellyfin-mpv-shim: 1.10.2 -> 1.10.3
Date: Sun, 28 Mar 2021 07:04:41 +0000
Message-ID: <117866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117866
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update to latest upstream release https://github.com/jellyfin/jellyfin-desktop/releases/tag/v1.10.3

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
```
/nix/store/2dg4z0lvp9s9k49bbqxil8y5xmd6p1k2-jellyfin-mpv-shim-1.10.2	  974082480
/nix/store/7q8nya34f4i1kckwnbfl2x2slr6b8wbk-jellyfin-mpv-shim-1.10.3	  974089216
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/117866
base-commit: e4ecc241b8377dd42b78ab58b58b8d057ea6f65f
