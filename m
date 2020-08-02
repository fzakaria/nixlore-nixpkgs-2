From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libplacebo: allow for latest glslang
Date: Sun, 02 Aug 2020 03:45:44 +0000
Message-ID: <94510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94510
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
to enable #93604 #94049

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

failures broken on master
```
[18 built (1 failed), 19 copied (51.3 MiB), 0.0 MiB DL]
error: build of '/nix/store/wwrcpdiljx05xdl7id6k7rwri240shkh-env.drv' failed
2 packages failed to build:
deepin.dde-file-manager deepin.startdde

18 packages built:
celluloid curseradio deepin.deepin-movie-reborn jellyfin-mpv-shim jftui libplacebo minitube mpc-qt mpv mpv-unwrapped mpvScripts.mpris plex-media-player plex-mpv-shim python37Packages.mpv python38Packages.mpv qimgv sublime-music tuijam
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94510
base-commit: 111221b93ad46bb7119686f0a89a7bf1d3ad5bd7
