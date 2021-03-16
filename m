From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] plexamp: 3.4.3 -> 3.4.4
Date: Tue, 16 Mar 2021 12:25:47 +0000
Message-ID: <116514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116514
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Changelog:

Added

    iOS: Siri shortcuts for the other radios (time travel, album, discovery).
    Desktop: Escape key navigates back.
    “Colorize Seekbar” setting.
    Car View mode works in landscape.

Fixed

    Android: Crash when blurred action bar was enabled.
    Don’t do “fast skipping” when tapping tracks in artist carousel.
    Casting to Chromecast in some cases was broken.
    Memory leak in player.
    Stutter moving to library grid screens.
    Player crash and memory leak.
    Crash loading invalid URLs.
    Buttons in Car View were ironically harder to tap.
    Don’t show “undefined” as a source in the downloads list.
    Make settings w/o explanation text easier to click/tap on.
    Casting to Chromecast was broken on networks with DNS rebind protection.
    Cast: Improved checking when playback fails.
    Cast: Transferring cloud play queue to Sonos or Plex player failed.
    Cast: Playing TIDAL items to Sonos devices didn’t work.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/116514
base-commit: f0b078ef9ddd1bcb960c0e2131fcfa4a3e78f549
