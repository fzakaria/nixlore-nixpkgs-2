From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-data-server: 3.38.4 -> 3.40.0
Date: Tue, 23 Mar 2021 05:36:21 +0000
Message-ID: <117319.c804631293@nixpkgs.nixlore.dev>
In-Reply-To: <117319@nixpkgs.nixlore.dev>
References: <117319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117319#issuecomment-804631293
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117319` at 6ef02039 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- xmonad_log_applet

  15 packages failed to build:

- almanah <https://gist.github.com/0c341fc0232e97217ca91558c9fcbc79>
- bubblemail <https://gist.github.com/e56e6836d7f74ed1e0136774ee7ea24e>
- calls <https://gist.github.com/a6e01774cefacda5b2d7e1ce9e5b6c37>
- elementary-planner <https://gist.github.com/2878bfc22e51974ee9a28e6dd0a0874c>
- evolution <https://gist.github.com/b37b48f7e47a4c6108efdce36c531d1d>
- evolution-ews <https://gist.github.com/8f462f54a5e907c5cdd1bfc87dfa346d>
- evolutionWithPlugins <https://gist.github.com/9143976c87b03aa8b5cb6f0e20e37b61>
- folks <https://gist.github.com/b881c1d20f3d6cc7d9654d36776773fe> (gnome3.folks)
- gnome3.geary <https://gist.github.com/0f7182a2cdc95a5064a568f4c80997c0>
- gnome3.gnome-contacts <https://gist.github.com/12fe306cfa1d2a14f763644347f24ff0>
- gnome3.gnome-maps <https://gist.github.com/4f8ed54725de054aab0ba3e73725d869>
- pantheon.elementary-calendar <https://gist.github.com/0ea27ebb9f4c77197cdb6edf025df9a7>
- pantheon.elementary-greeter <https://gist.github.com/31d9803cf1e5154cdecc5319db560888>
- pantheon.wingpanel-indicator-datetime <https://gist.github.com/5e80404f06cb509b3139c03a0d66301f>
- pantheon.wingpanel-with-indicators <https://gist.github.com/9a3561eecfb8822b2465156b89358370>

  2 packages skipped due to time constraints:

- dropbox-cli
- empathy (gnome3.empathy)

  28 packages built successfully:

- adapta-gtk-theme
- chrome-gnome-shell
- evolution-data-server (gnome3.evolution-data-server ,gnome3.evolution_data_server)
- gnome-photos (gnome3.gnome-photos)
- gnome3.bijiben (gnome3.gnome-notes)
- gnome3.file-roller
- gnome3.gnome-applets
- gnome3.gnome-boxes
- gnome3.gnome-calendar
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-flashback
- gnome3.gnome-panel
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-todo
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gnome-user-share
- gnome3.nautilus
- gnome3.nautilus-python
- gnome3.pomodoro
- tracker-miners (gnome3.tracker-miners)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- kgx
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/gnome-3/core/evolution-data-server/default.nix:19:5:
```
   |
19 |     (substituteAll {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/core/evolution-data-server/default.nix:61:5:
```
   |
61 |     license = licenses.lgpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117319` at 6ef02039 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- gnome3.gnome-books
- gnome3.gnome-documents
- xmonad_log_applet

  13 packages failed to build:

- almanah <https://gist.github.com/22f23bc5d080caadc6f9dc4f7c320740>
- bubblemail <https://gist.github.com/3c7729674c28af3d1a9108507b086066>
- calls <https://gist.github.com/7ad380d01d18bead87517f33f9e1870e>
- evolution <https://gist.github.com/f7097efaf44235be2319cf1e9a154951>
- evolution-ews <https://gist.github.com/072f34e15751468413caaa7406dc3067>
- folks <https://gist.github.com/ec9c50b5551c1387d88aec6ceb83dbb8> (gnome3.folks)
- gnome3.geary <https://gist.github.com/ce86f4d35c9fbed5b42e209688055f9a>
- gnome3.gnome-contacts <https://gist.github.com/d7f42b16b98b3042de9076038f405aa6>
- gnome3.gnome-maps <https://gist.github.com/17f2d685997751bbda7d3584c2e0b0a1>
- pantheon.elementary-calendar <https://gist.github.com/26596c824803992cfc4b63714dca5386>
- pantheon.elementary-greeter <https://gist.github.com/dc0c6550282e9103d2b6e2589eba8625>
- pantheon.wingpanel-indicator-datetime <https://gist.github.com/aaa1d4b0b4bb6938615834bab3127c1c>
- pantheon.wingpanel-with-indicators <https://gist.github.com/850c01e9c3d003e511b1c2080ac2724b>

  1 package skipped due to time constraints:

- empathy (gnome3.empathy)

  27 packages built successfully:

- adapta-gtk-theme
- chrome-gnome-shell
- evolution-data-server (gnome3.evolution-data-server ,gnome3.evolution_data_server)
- gnome-photos (gnome3.gnome-photos)
- gnome3.bijiben (gnome3.gnome-notes)
- gnome3.file-roller
- gnome3.gnome-applets
- gnome3.gnome-boxes
- gnome3.gnome-calendar
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-flashback
- gnome3.gnome-panel
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-todo
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gnome-user-share
- gnome3.nautilus
- gnome3.nautilus-python
- gnome3.pomodoro
- tracker-miners (gnome3.tracker-miners)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- kgx
- pantheon.elementary-session-settings
- pantheon.extra-elementary-contracts

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/gnome-3/core/evolution-data-server/default.nix:19:5:
```
   |
19 |     (substituteAll {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/core/evolution-data-server/default.nix:61:5:
```
   |
61 |     license = licenses.lgpl2;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
