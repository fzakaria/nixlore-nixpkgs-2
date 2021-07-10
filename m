From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: 3.40.2 -> 3.40.3
Date: Sat, 10 Jul 2021 00:40:28 +0000
Message-ID: <129784.c877524017@nixpkgs.nixlore.dev>
In-Reply-To: <129784@nixpkgs.nixlore.dev>
References: <129784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129784#issuecomment-877524017
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129784` at 605f89e8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- gnome.gnome-documents <https://gist.github.com/b371d19a08fd21180456c7f6b0e946bd>
- gnome.gnome-todo <https://gist.github.com/6daec8bb1f7c458bda34ef36f564f506>
- xmonad_log_applet <https://gist.github.com/4e290e3028798d14b5afadf0082897ea>

  9 packages skipped due to time constraints:

- adapta-gtk-theme
- dropbox-cli
- empathy (gnome.empathy)
- gnome-photos (gnome.gnome-photos)
- gnome.geary
- gnome.gnome-applets
- gnome.gnome-boxes
- gnome.gnome-control-center (gnome.gnome_control_center)
- phosh

  38 packages built successfully:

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
- gnome.bijiben (gnome.gnome-notes)
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-calendar
- gnome.gnome-contacts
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
- pantheon.elementary-mail
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators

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

--------

Result of `nixpkgs-review pr 129784` at 605f89e8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- gnome.gnome-documents <https://gist.github.com/5371669e9ba0e99949e2ac90b9a296ae>
- gnome.gnome-todo <https://gist.github.com/48370c9bd1192410a1e5da3d125e4467>
- xmonad_log_applet <https://gist.github.com/5faa2c2953af13b192b6cec45494bac4>

  7 packages skipped due to time constraints:

- adapta-gtk-theme
- calls
- empathy (gnome.empathy)
- gnome.geary
- gnome.gnome-applets
- gnome.gnome-control-center (gnome.gnome_control_center)
- phosh

  36 packages built successfully:

- almanah
- bubblemail
- chrome-gnome-shell
- evolution
- evolution-data-server (gnome.evolution-data-server ,gnome.evolution_data_server)
- evolution-ews
- folks (gnome.folks)
- gnome-photos (gnome.gnome-photos)
- gnome.bijiben (gnome.gnome-notes)
- gnome.file-roller
- gnome.gnome-books
- gnome.gnome-boxes
- gnome.gnome-calendar
- gnome.gnome-contacts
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
- pantheon.elementary-mail
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-with-indicators

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
