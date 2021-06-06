From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphene: fix nixos test
Date: Sun, 06 Jun 2021 15:55:58 +0000
Message-ID: <125959.c855420704@nixpkgs.nixlore.dev>
In-Reply-To: <125959@nixpkgs.nixlore.dev>
References: <125959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125959#issuecomment-855420704
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125959` at c378107b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome.gnome-todo <https://gist.github.com/4986089c3012aae7f8cd05292a5bb053>

  30 packages built successfully:

- adapta-gtk-theme
- chrome-gnome-shell
- fcitx5-gtk
- fcitx5-with-addons
- gnome-hexgl
- gnome.gnome-chess
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gpaste
- gnome.mutter
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- graphene
- gthree
- gtk4
- gtkmm4
- gtksourceview5
- helvum
- kooha
- libadwaita
- megapixels
- mousai
- notejot
- pantheon.elementary-session-settings
- phoc
- phosh

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125959` at c378107b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gnome.gnome-todo <https://gist.github.com/c055f7d5deba9156d98b190a028a796a>

  1 package skipped due to time constraints:

- authenticator

  33 packages built successfully:

- adapta-gtk-theme
- chrome-gnome-shell
- fcitx5-gtk
- fcitx5-with-addons
- gnome-hexgl
- gnome.gnome-chess
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gpaste
- gnome.mutter
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gnomeExtensions.system-monitor
- graphene
- gthree
- gtk4
- gtkmm4
- gtksourceview5
- helvum
- kooha
- libadwaita
- megapixels
- mousai
- notejot
- pantheon.elementary-session-settings
- phoc
- phosh
- wrapGAppsHook4

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
