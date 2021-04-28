From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: 1.20.7.1 -> 1.20.9
Date: Wed, 28 Apr 2021 08:07:05 +0000
Message-ID: <120988.c828245343@nixpkgs.nixlore.dev>
In-Reply-To: <120988@nixpkgs.nixlore.dev>
References: <120988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120988#issuecomment-828245343
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120988` at 8fb7796a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- mfcl8690cdwcupswrapper
- staruml
- termius

  4 packages failed to build:

- mailspring <https://gist.github.com/c50cc22f560632a8cd7d0f98097fd4c2>
- minergate <https://gist.github.com/28e7a1c88c70e2c0ad88bf420102d0c3>
- minergate-cli <https://gist.github.com/0924aeca7766c308a58bb855653a0251>
- opera <https://gist.github.com/421cf6f570d9c78346280b079c77b0a6>

  56 packages skipped due to time constraints:

- appgate-sdp
- aws-workspaces
- bitscope.chart
- bitscope.console
- bitscope.display
- bitscope.dso
- bitscope.logic
- bitscope.meter
- bitscope.proto
- bitscope.server
- ...

  46 packages built successfully:

- bdf2psf
- bitwarden
- blackfire
- brave
- debian-devscripts
- debootstrap
- dpkg
- enpass
- exodus
- fahviewer
- fx_cast_bridge
- fxlinuxprint
- fxlinuxprintutil
- gohufont
- google-play-music-desktop-player
- hakuneko
- hyper
- insomnia
- jicofo
- jitsi-videobridge
- koreader
- molly-guard
- mullvad-vpn
- openbazaar-client
- pcsc-safenet
- php73Extensions.blackfire
- php74Extensions.blackfire
- php80Extensions.blackfire
- plexRaw
- polar-bookshelf
- signal-desktop
- signumone-ks
- simplenote
- ssm-session-manager-plugin
- stride
- typora
- unifi (unifi6)
- unifi5
- unifiLTS
- unixODBCDrivers.msodbcsql17
- uw-ttyp0
- viber
- vivaldi-ffmpeg-codecs
- webtorrent_desktop
- wire-desktop
- xidel

  9 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'install-data-local:' doesn't match anything in file './lib/dpkg/Makefile.in'
Near pkgs/tools/package-management/dpkg/default.nix:69:0:
```
   |
69 |     description = "The Debian package manager";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'install-data-local:' doesn't match anything in file './dpkg-deb/Makefile.in'
Near pkgs/tools/package-management/dpkg/default.nix:69:0:
```
   |
69 |     description = "The Debian package manager";
   | ^
```
- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/package-management/dpkg/default.nix:34:3:
```
   |
34 |   patchPhase = ''
   |   ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'install-data-local:' doesn't match anything in file './lib/compat/Makefile.in'
Near pkgs/tools/package-management/dpkg/default.nix:69:0:
```
   |
69 |     description = "The Debian package manager";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'install-data-local:' doesn't match anything in file './Makefile.in'
Near pkgs/tools/package-management/dpkg/default.nix:69:0:
```
   |
69 |     description = "The Debian package manager";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'install-data-local:' doesn't match anything in file './t-func/Makefile.in'
Near pkgs/tools/package-management/dpkg/default.nix:69:0:
```
   |
69 |     description = "The Debian package manager";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'install-data-local:' doesn't match anything in file './scripts/mk/Makefile.in'
Near pkgs/tools/package-management/dpkg/default.nix:69:0:
```
   |
69 |     description = "The Debian package manager";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'install-data-local:' doesn't match anything in file './lib/dpkg/t/Makefile.in'
Near pkgs/tools/package-management/dpkg/default.nix:69:0:
```
   |
69 |     description = "The Debian package manager";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'install-data-local:' doesn't match anything in file './lib/Makefile.in'
Near pkgs/tools/package-management/dpkg/default.nix:69:0:
```
   |
69 |     description = "The Debian package manager";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
