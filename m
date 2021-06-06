From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] evolution-data-server: 3.40.1 -> 3.40.2
Date: Sun, 06 Jun 2021 10:46:02 +0000
Message-ID: <125926.c855377759@nixpkgs.nixlore.dev>
In-Reply-To: <125926@nixpkgs.nixlore.dev>
References: <125926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125926#issuecomment-855377759
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125926` at 67f11fe4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- gnome.gnome-documents <https://gist.github.com/b847388ea91e65882250fc59df9d35b7>
- gnome.gnome-todo <https://gist.github.com/5e0924dfb550fa31a2bca2db5af0e027>
- xmonad_log_applet <https://gist.github.com/9f8ca3cf6ebb0642905a7ca8158ccee2>

  1 package skipped due to time constraints:

- adapta-gtk-theme

  41 packages built successfully:

- almanah
- bubblemail
- calls
- chrome-gnome-shell
- empathy (gnome.empathy)
- evolution
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- evolution-ews
- folks (gnome.folks)
- gnome-photos (gnome.gnome-photos)
- gnome.bijiben (gnome.gnome-notes)
- gnome.file-roller
- gnome.geary
- gnome.gnome-applets
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-calendar
- gnome.gnome-contacts
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-flashback
- gnome.gnome-maps
- gnome.gnome-panel
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- gnome.pomodoro
- tracker-miners (gnome.tracker-miners)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- kgx
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- phosh

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125926` at 67f11fe4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- gnome.gnome-documents <https://gist.github.com/ec301d6f165bf28c8be07f6b6cf757b1>
- gnome.gnome-todo <https://gist.github.com/79b7a3157f58195c363b44f8a94790ce>
- xmonad_log_applet <https://gist.github.com/4d23b0b7c76e03e5540389bd044d4b6f>

  2 packages skipped due to time constraints:

- dropbox-cli
- empathy (gnome.empathy)

  44 packages built successfully:

- adapta-gtk-theme
- almanah
- bubblemail
- calls
- chrome-gnome-shell
- elementary-planner
- evolution
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- evolution-ews
- evolutionWithPlugins
- folks (gnome.folks)
- gnome-photos (gnome.gnome-photos)
- gnome.bijiben (gnome.gnome-notes)
- gnome.file-roller
- gnome.geary
- gnome.gnome-applets
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-calendar
- gnome.gnome-contacts
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-flashback
- gnome.gnome-maps
- gnome.gnome-panel
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gnome-user-share
- gnome.nautilus
- gnome.nautilus-python
- gnome.pomodoro
- tracker-miners (gnome.tracker-miners)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- kgx
- pantheon.elementary-calendar
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators
- phosh

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/desktops/gnome/core/evolution-data-server/default.nix:19:5:
```
   |
19 |     (substituteAll {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome/core/evolution-data-server/default.nix:62:5:
```
   |
62 |     license = licenses.lgpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
