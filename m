From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: 3.40.1 -> 3.40.2
Date: Sat, 05 Jun 2021 07:39:11 +0000
Message-ID: <125757.c855199869@nixpkgs.nixlore.dev>
In-Reply-To: <125757@nixpkgs.nixlore.dev>
References: <125757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125757#issuecomment-855199869
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125757` at c8b5bc9c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- gnome.gnome-documents <https://gist.github.com/54f5d13b2081ccd55b5f12093beb07b7>
- gnome.gnome-todo <https://gist.github.com/8a27e7af4da7c413508eaaf2c02c7418>
- xmonad_log_applet <https://gist.github.com/d447f4d4a58a1fa52eefdd4690f7662e>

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

Result of `nixpkgs-review pr 125757` at c8b5bc9c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- gnome.gnome-documents <https://gist.github.com/0bd9c2831003f3c2e2869f62b8aa20a0>
- gnome.gnome-todo <https://gist.github.com/b3ab520fef2bd0da52d79a3d471d7fce>
- xmonad_log_applet <https://gist.github.com/afafb2acfa17763f3039b69d76a9d71a>

  2 packages skipped due to time constraints:

- adapta-gtk-theme
- dropbox-cli

  44 packages built successfully:

- almanah
- bubblemail
- calls
- chrome-gnome-shell
- elementary-planner
- empathy (gnome.empathy)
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
