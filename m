From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jellyfin-mpv-shim: 1.10.4 -> 2.0.1
Date: Tue, 20 Apr 2021 06:53:01 +0000
Message-ID: <119927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119927
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Update to latest release https://github.com/jellyfin/jellyfin-mpv-shim/releases/tag/v2.0.0 [(changes)](https://github.com/jellyfin/jellyfin-mpv-shim/compare/v1.10.4...v2.0.0)

Upstream removed the desktop mode, since now there is the new `jellyfin-media-player` as a replacement for the desktop mode. Should there be a notice / changelog for that? The desktop mode was not in a stable channel.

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
/nix/store/y06995wa30h49rir7zwpy84a35js3ckp-jellyfin-mpv-shim-1.10.4	  953988312
/nix/store/9pvi8dcpf0d5fqlbg3zfs26kvnwfrm4y-jellyfin-mpv-shim-2.0.0	  904213992
/nix/store/iaamjq35jhdpk8nl15mk2k2kmaamzcr0-jellyfin-mpv-shim-2.0.1	  901268936
```
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/119927
base-commit: 63f8170ca4984b99985d0b5289ad7d456448786e
