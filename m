From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] jellyfin-mpv-shim: 1.7.1 -> 1.10.1, enable desktop mode
Date: Wed, 10 Mar 2021 13:00:27 +0000
Message-ID: <115767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115767
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update to [latest upstream release](https://github.com/iwalton3/jellyfin-mpv-shim/releases/tag/v1.10.0). Also enabled the desktop version of the MPV shim.

Supersedes #108989.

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
/nix/store/isfmqkbdw0fgwfac6sjbfx80cpd5gc1q-jellyfin-mpv-shim-1.7.1	  477168640
/nix/store/hlskj8yjwys8dznqkaiw3wmqyx08p2zj-jellyfin-mpv-shim-1.10.1	  963861152
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/115767
base-commit: 84b23a91bd3d3755e5052e5f1c4a70d82ac67d3f
