From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] libcdr: fix build
Date: Tue, 23 Feb 2021 16:43:40 +0000
Message-ID: <114084.c784339343@nixpkgs.nixlore.dev>
In-Reply-To: <114084@nixpkgs.nixlore.dev>
References: <114084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114084#issuecomment-784339343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114084` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- gnome3.gnome-documents

  7 packages failed to build and already failed to build on hydra master:

- (gnome3.gnome_session): log was empty
- (gnome3.gnome_shell): log was empty
- (gnome3.gnome_terminal): log was empty
- (gnome3.gnome-tweak-tool): log was empty
- (libreoffice-still-unwrapped): log was empty
- spring: log was empty
- springLobby: log was empty

  33 packages failed to build and are new build failures:

- adapta-gtk-theme: log was empty
- asciidoc-full: log was empty
- asciidoc-full-with-plugins: log was empty
- btrbk: log was empty
- ccache: log was empty
- ccacheStdenv: log was empty
- ccacheWrapper: log was empty
- chrome-gnome-shell: log was empty
- cinnamon.cinnamon-screensaver: log was empty
- clevis: log was empty
- disorderfs: log was empty
- emojione: log was empty
- gnome3.gnome-session: log was empty
- gnome3.gnome-shell: log was empty
- gnome3.gnome-terminal: log was empty
- gnome3.gnome-tweaks: log was empty
- gnome3.pomodoro: log was empty
- gnomeExtensions.easyScreenCast: log was empty
- gnomeExtensions.gsconnect: log was empty
- gnomeExtensions.night-theme-switcher: log was empty
- herbstluftwm: log was empty
- libreoffice-fresh: log was empty
- libreoffice-fresh-unwrapped: log was empty
- libreoffice-qt: log was empty
- libreoffice-still: log was empty
- libreoffice-unwrapped: log was empty
- luksmeta: log was empty
- odpdown: log was empty
- pantheon.elementary-session-settings: log was empty
- rep: log was empty
- tang: log was empty
- udiskie: log was empty
- unoconv: log was empty

21 packages built:

- arc-theme
- arx-libertatis
- bibata-cursors
- bibata-cursors-translucent
- bibata-extra-cursors
- capitaine-cursors
- cinnamon.iso-flags-png-320x420
- cinnamon.iso-flags-svg
- dblatexFull
- fim
- inkscape
- inkscape-with-extensions
- iso-flags
- libcdr
- mate.mate-utils
- mojave-gtk-theme
- numix-cursor-theme
- numix-solarized-gtk-theme
- plata-theme
- pop-gtk-theme
- wpa_supplicant_gui

Failures are due to python3.8-SQLAlchemy but libcdr builds now.
