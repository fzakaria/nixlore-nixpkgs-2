From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Inline more of the static overlay
Date: Tue, 05 Jan 2021 00:57:50 +0000
Message-ID: <108350.c754318067@nixpkgs.nixlore.dev>
In-Reply-To: <108350@nixpkgs.nixlore.dev>
References: <108350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108350#issuecomment-754318067
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108350` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

12 packages marked as broken and skipped:

- clfswm
- gnome3.gnome-books
- gnome3.gnome-documents
- gscan2pdf
- libsForQt512.discover
- libsForQt514.discover
- python37Packages.pyslurm
- python38Packages.pyslurm
- python39Packages.pyslurm
- stumpwm
- stumpwm-git
- vimiv

2 packages blacklisted:

- tests.nixos-functions.nixos-test
- tests.nixos-functions.nixosTest-test

  29 packages failed to build and are new build failures:

- glom: log was empty
- gnome3.gnome-boxes: log was empty
- gtkd: log was empty
- ib-controller: log was empty
- jucipp: log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- kodi: log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- kodi-gbm: log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- kodi-wayland: log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- kodiGBM: log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- kodiPlain: log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- (kodiPlugins.kodi): log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- kodiPlainWayland: log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- kodiPlugins.inputstream-adaptive: log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- kodiPlugins.joystick: log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- kodiPlugins.kodi-platform: log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- kodiPlugins.pvr-hdhomerun: log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- kodiPlugins.pvr-hts: log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- kodiPlugins.pvr-iptvsimple: log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- kodiPlugins.steam-controller: log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- kodiPlugins.vfs-libarchive: log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- kodiPlugins.vfs-sftp: log https://hastebin.com/raw/ubuyigaxuc <https://hastebin.com/raw/ubuyigaxuc>
- nasc: log was empty
- pantheon.appcenter: log was empty
- python37Packages.xdot: log https://hastebin.com/raw/idoyufeziz <https://hastebin.com/raw/idoyufeziz>
- python39Packages.powerline: log https://hastebin.com/raw/idoyufeziz <https://hastebin.com/raw/idoyufeziz>
- python39Packages.xdot: log https://hastebin.com/raw/walupikexi <https://hastebin.com/raw/walupikexi>
- pytrainer: log https://hastebin.com/raw/walupikexi <https://hastebin.com/raw/walupikexi>
- sequeler: log https://hastebin.com/raw/walupikexi <https://hastebin.com/raw/walupikexi>
- tilix: log https://hastebin.com/raw/walupikexi <https://hastebin.com/raw/walupikexi>

236 packages built:

- adapta-gtk-theme
- akira-unstable
- almanah
- amtk
- autokey
- autotiling
- balsa
- betterlockscreen
- caffeine-ng
- calls
- chrome-gnome-shell
- compcert
- contrast
- coqPackages.contribs.zorns-lemma
- coq_8_10
- coq_8_11
- coq_8_12
- coq_8_13
- crowbar
- deco
- deja-dup
- denemo
- dockbarx
- ephemeral
- epiphany (gnome3.epiphany)
- feeds
- flashfocus
- flatpak
- flatpak-builder
- flent
- fractal
- framac
- gImageReader
- gajim
- genxword
- girara
- gitg (gnome3.gitg)
- gjs (gnome3.gjs)
- gksu
- glade (gnome3.glade)
- gnome-builder
- gnome-latex
- gnome-passwordsafe
- gnome-photos (gnome3.gnome-photos)
- gnome-podcasts
- gnome-tour
- gnome-usage (gnome3.gnome-usage)
- gnome3.accerciser
- gnome3.anjuta
- gnome3.bijiben (gnome3.gnome-notes)
- gnome3.devhelp
- gnome3.geary
- gnome3.gedit
- gnome3.gnome-calculator
- gnome3.gnome-calendar
- gnome3.gnome-characters
- gnome3.gnome-clocks
- gnome3.gnome-contacts
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-initial-setup
- gnome3.gnome-maps
- gnome3.gnome-music
- gnome3.gnome-screenshot
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-software
- gnome3.gnome-sound-recorder
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gnome-weather
- gnome3.gpaste
- gtksourceview (gnome3.gtksourceview ,gtksourceview3 ,xfce.gtksourceview)
- gtksourceview4 (gnome3.gtksourceview4)
- gtksourceviewmm (gnome3.gtksourceviewmm)
- libdazzle (gnome3.libdazzle)
- meld (gnome3.meld)
- gnome3.mutter
- pantheon.mutter (gnome3.mutter334)
- nemiver (gnome3.nemiver)
- gnome3.polari
- gnome3.pomodoro
- gnome3.seahorse
- gnome3.sushi
- gnomeExtensions.drop-down-terminal
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gnomeExtensions.system-monitor
- gnunet-gtk
- gobby5
- gretl
- gtg
- gtkpod
- gtksourceviewmm4
- gtranslator
- gummi
- gupnp-tools
- haskellPackages.gi-gtksource
- haskellPackages.gi-ostree
- i3
- i3-balance-workspace
- i3-gaps
- i3-layout-manager
- i3-resurrect
- i3-wk-switch
- i3altlayout
- jellyfin-mpv-shim
- kmymoney
- libgksu
- libhandy
- libhandy_0
- plasma5.discover (libsForQt5.discover)
- lollypop
- lutris
- lutris-free
- malcontent-ui
- marker
- mate.mate-applets
- mate.mate-tweak
- mate.pluma
- minder
- minishift
- monitor
- multilockscreen
- neap
- newsflash
- notejot
- notes-up
- ocaml-top
- ostree
- pantheon.elementary-code
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-onboarding
- pantheon.elementary-session-settings
- pantheon.gala
- pantheon.notes-up
- pantheon.sideload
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
- paperwork
- ping
- plover.dev
- plover.stable
- polybarFull
- powerline (python38Packages.powerline)
- pspp
- python37Packages.dogtail
- python37Packages.ewmh
- python37Packages.i3ipc
- python37Packages.liblarch
- python37Packages.powerline
- python37Packages.py3status
- python37Packages.pynput
- python37Packages.pystray
- python37Packages.pywebview
- python37Packages.ueberzug
- python37Packages.xlib
- python38Packages.dogtail
- python38Packages.ewmh
- python38Packages.i3ipc
- python38Packages.liblarch
- python38Packages.py3status
- python38Packages.pynput
- python38Packages.pystray
- python38Packages.pywebview
- ueberzug (python38Packages.ueberzug)
- xdot (python38Packages.xdot)
- python38Packages.xlib
- python39Packages.dogtail
- python39Packages.ewmh
- python39Packages.i3ipc
- python39Packages.liblarch
- python39Packages.py3status
- python39Packages.pystray
- python39Packages.pywebview
- python39Packages.ueberzug
- python39Packages.xlib
- quilter
- quodlibet
- quodlibet-full
- quodlibet-without-gst-plugins
- quodlibet-xine
- quodlibet-xine-full
- rabbitvcs
- raiseorlaunch
- rednotebook
- remarkable-mouse
- rpm-ostree
- run-scaled
- safeeyes
- satallax
- screenfetch
- setzer
- shortwave
- slurm
- slurm-spank-x11
- sway-contrib.inactive-windows-transparency
- sysprof
- tepl
- tigervnc
- tightvnc
- vala-language-server
- virt-manager
- virtscreen
- why3
- x11docker
- x11vnc
- x2goserver
- xdg-desktop-portal
- xdg-desktop-portal-gtk
- xfce.mousepad
- xfce.xfce4-dockbarx-plugin (xfce.xfce4_dockbarx_plugin)
- xkb-switch-i3
- xorg.xauth
- xorg.xdpyinfo
- xorg.xinit
- xpad
- xpra
- xrdp
- xtrace
- xvfb_run
- yaxg
- zathura

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

dockbarx:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

i3altlayout:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

jellyfin-mpv-shim:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

mate.mate-tweak:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

paperwork:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

raiseorlaunch:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

remarkable-mouse:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

xdot:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

dockbarx:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

i3altlayout:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

jellyfin-mpv-shim:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

mate.mate-tweak:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

paperwork:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

raiseorlaunch:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

remarkable-mouse:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

xdot:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

dockbarx:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

i3altlayout:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

jellyfin-mpv-shim:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

mate.mate-tweak:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

paperwork:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

raiseorlaunch:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

remarkable-mouse:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

xdot:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

dockbarx:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

i3altlayout:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

jellyfin-mpv-shim:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

mate.mate-tweak:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

paperwork:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

raiseorlaunch:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

remarkable-mouse:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

xdot:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
