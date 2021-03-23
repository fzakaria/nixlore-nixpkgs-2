From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdazzle: 3.38.0 -> 3.40.0
Date: Tue, 23 Mar 2021 18:23:44 +0000
Message-ID: <117366.c805128791@nixpkgs.nixlore.dev>
In-Reply-To: <117366@nixpkgs.nixlore.dev>
References: <117366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117366#issuecomment-805128791
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117366` at 4dd862ae run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- gnome-builder <https://gist.github.com/caf9648945f25feb62fab4800f1521a9>
- gtranslator <https://gist.github.com/ec4f6e9a56cd5c9e70b3718c5a3446b4>
- vala-language-server <https://gist.github.com/c72c4f0d24d49f8d56323d335f0f660e>

  1 package skipped due to time constraints:

- adapta-gtk-theme

  39 packages built successfully:

- chrome-gnome-shell
- ephemeral
- epiphany (gnome3.epiphany)
- gitg (gnome3.gitg)
- gnome-photos (gnome3.gnome-photos)
- gnome-usage (gnome3.gnome-usage)
- gnome3.gnome-calendar
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-music
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gpaste
- libdazzle (gnome3.libdazzle)
- gnome3.mutter
- pantheon.mutter (gnome3.mutter334)
- gnome3.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- monitor
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.gala
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-with-indicators
- sysprof

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/libdazzle/default.nix:25:3:
```
   |
25 |   checkPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117366` at 4dd862ae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- adapta-gtk-theme
- gnome3.gnome-control-center (gnome3.gnome_control_center)

  44 packages built successfully:

- chrome-gnome-shell
- ephemeral
- epiphany (gnome3.epiphany)
- gitg (gnome3.gitg)
- gnome-builder
- gnome-photos (gnome3.gnome-photos)
- gnome-usage (gnome3.gnome-usage)
- gnome3.gnome-calendar
- gnome3.gnome-music
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gpaste
- libdazzle (gnome3.libdazzle)
- gnome3.mutter
- pantheon.mutter (gnome3.mutter334)
- gnome3.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gnomeExtensions.system-monitor
- gtranslator
- monitor
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-session-settings
- pantheon.gala
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- pantheon.wingpanel-with-indicators
- sysprof
- vala-language-server

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/development/libraries/libdazzle/default.nix:25:3:
```
   |
25 |   checkPhase = ''
   |   ^
```
