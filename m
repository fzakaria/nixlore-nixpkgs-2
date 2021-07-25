From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gdm: 40.0 -> 40.1
Date: Sun, 25 Jul 2021 14:45:15 +0000
Message-ID: <131442.c886212247@nixpkgs.nixlore.dev>
In-Reply-To: <131442@nixpkgs.nixlore.dev>
References: <131442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131442#issuecomment-886212247
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131442` at 4c842cc4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- xmonad_log_applet <https://gist.github.com/da99273d7fc88e0342aacad726607e3c>

  17 packages built successfully:

- adapta-gtk-theme
- chrome-gnome-shell
- gnome.gdm
- gnome.gnome-applets
- gnome.gnome-flashback
- gnome.gnome-initial-setup
- gnome.gnome-panel
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- pantheon.elementary-session-settings
- phosh

  2 suggestions:

- warning: unused-argument

Unused argument: `libxml2`.
Near pkgs/desktops/gnome/core/gdm/default.nix:12:3:
```
   |
12 | , libxml2
   |   ^
```
- warning: unused-argument

Unused argument: `librsvg`.
Near pkgs/desktops/gnome/core/gdm/default.nix:27:3:
```
   |
27 | , librsvg
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131442` at 4c842cc4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- xmonad_log_applet <https://gist.github.com/0c77021cd24746715a4435a77d653298>

  16 packages built successfully:

- adapta-gtk-theme
- chrome-gnome-shell
- gnome.gdm
- gnome.gnome-applets
- gnome.gnome-flashback
- gnome.gnome-initial-setup
- gnome.gnome-panel
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- pantheon.elementary-session-settings
- phosh

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
