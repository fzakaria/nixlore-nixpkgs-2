From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: fix build on AArch64
Date: Mon, 04 Oct 2021 20:47:59 +0000
Message-ID: <140514.c933843209@nixpkgs.nixlore.dev>
In-Reply-To: <140514@nixpkgs.nixlore.dev>
References: <140514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140514#issuecomment-933843209
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140514` at 9c953d5d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- easyeffects
- obs-studio-plugins.obs-ndi

  5 packages failed to build:

- chromium <https://gist.github.com/9bc6c79a5ba360e4ecd1e4c1ef4583ea>
- fast-cli <https://gist.github.com/240d33adc7ba2cbf11c81064c1f45df0>
- puppeteer-cli <https://gist.github.com/44b98b292e15099fe41ffb05651ab92b>
- sharedown <https://gist.github.com/a25f185cd0a7d876e76ac1d19e1fe9d4>
- ungoogled-chromium <https://gist.github.com/02bf3ca4f2fd1b2eda6bcf8a5f7901d7>

  67 packages skipped due to time constraints:

- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- empathy (gnome.empathy)
- firefox-esr-unwrapped (firefox-esr-78-unwrapped ,firefoxPackages.firefox-esr-78)
- firefox-esr-91-unwrapped (firefoxPackages.firefox-esr-91)
- xulrunner (firefox-unwrapped)
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.pomodoro
- kdev-php
- ...

  43 packages built successfully:

- chrome-gnome-shell
- gnome.cheese
- gnome.gnome-contacts
- gnome.gnome-remote-desktop
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gpaste
- gnome.mutter
- gnome.mutter338 (pantheon.mutter)
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- helvum
- libsForQt5.kwin (libsForQt515.kwin ,plasma5Packages.kwin)
- monitor
- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.gala
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-with-plugs
- pantheon.wingpanel
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-a11y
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
- phoc
- pipewire
- vimix-gtk-themes
- whitesur-gtk-theme
- xdg-desktop-portal
- xdg-desktop-portal-gtk
- xdg-desktop-portal-wlr

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
