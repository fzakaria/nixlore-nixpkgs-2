From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libnice: 0.1.16 -> 0.1.18
Date: Thu, 24 Dec 2020 01:08:09 +0000
Message-ID: <107477.r558290814@nixpkgs.nixlore.dev>
In-Reply-To: <107477@nixpkgs.nixlore.dev>
References: <107477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107477#pullrequestreview-558290814
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/107477

6 packages marked as broken and skipped:
gnome3.gnome-books gnome3.gnome-documents libsForQt512.kdenlive libsForQt514.kdenlive openmodelica xmonad_log_applet

10 packages failed to build:
citrix_workspace citrix_workspace_20_04_0 citrix_workspace_20_06_0 citrix_workspace_20_09_0 citrix_workspace_20_10_0 glom gnome3.geary gtkd ib-controller tilix

284 packages built:
adapta-gtk-theme almanah apostrophe aravis areca astroid audio-recorder azureus balsa baresip birdfont bookworm brasero brasero-original bubblemail byzanz calls cawbird chrome-gnome-shell cinnamon.cinnamon-common cinnamon.cinnamon-control-center cinnamon.cinnamon-gsettings-overrides cinnamon.cinnamon-screensaver claws-mail-gtk3 denemo dropbox-cli eclipse-mat eclipses.eclipse-committers eclipses.eclipse-cpp eclipses.eclipse-java eclipses.eclipse-modeling eclipses.eclipse-platform eclipses.eclipse-rcp eclipses.eclipse-rust eclipses.eclipse-scala-sdk eclipses.eclipse-sdk elementary-planner empathy enlightenment.rage eolie ephemeral epiphany evince evolution-data-server evolution-ews farstream feedreader feeds folks fractal gajim gcompris gfbgraph glade gmrender-resurrect gnome-builder gnome-keysign gnome-network-displays gnome-online-accounts gnome-photos gnome-podcasts gnome-recipes gnome-tour gnome-usage gnome3.bijiben gnome3.cheese gnome3.devhelp gnome3.evolution gnome3.file-roller gnome3.gnome-applets gnome3.gnome-boxes gnome3.gnome-calendar gnome3.gnome-clocks gnome3.gnome-contacts gnome3.gnome-control-center gnome3.gnome-flashback gnome3.gnome-initial-setup gnome3.gnome-maps gnome3.gnome-music gnome3.gnome-online-miners gnome3.gnome-panel gnome3.gnome-screenshot gnome3.gnome-session gnome3.gnome-shell gnome3.gnome-software gnome3.gnome-sound-recorder gnome3.gnome-terminal gnome3.gnome-todo gnome3.gnome-tweaks gnome3.gnome-user-share grilo-plugins gnome3.gvfs libgdata libgepub libzapojit gnome3.nautilus gnome3.nautilus-python gnome3.polari gnome3.pomodoro gnome3.rygel gnome3.seahorse shotwell gnome3.sushi gnome3.totem tracker-miners webkitgtk yelp gnomeExtensions.easyScreenCast gnomeExtensions.gsconnect gnomeExtensions.night-theme-switcher gnucash gnunet-gtk gnvim gnvim-unwrapped gscrabble gst_all_1.gst-editing-services gst_all_1.gst-plugins-bad gst_all_1.gst-rtsp-server gst_all_1.gst-vaapi gthumb haskellPackages.reflex-dom haskellPackages.webkit2gtk3-javascriptcore ipscan libsForQt5.dragon libsForQt5.kdenlive kicad-small kicad-unstable-small libhandy libnice libreoffice libreoffice-fresh libreoffice-fresh-unwrapped libreoffice-qt libreoffice-unwrapped libsForQt5.phonon-backend-gstreamer libsForQt5.telepathy libsForQt512.dragon libsForQt512.phonon-backend-gstreamer libsForQt512.telepathy libsForQt514.dragon libsForQt514.phonon-backend-gstreamer libsForQt514.telepathy liferea lispPackages.cl-webkit2 lispPackages.nyxt lollypop luakit lutris lutris-free lutris-unwrapped mailnag mailnagWithPlugins mapmap marker mate.atril mate.mate-user-guide mavproxy meteo midori-unwrapped mmex mopidy-iris mopidy-local mopidy-mopify mopidy-mpd mopidy-mpris mopidy-musicbox-webclient mopidy-somafm mopidy-soundcloud mopidy-spotify-tunigo mopidy-tunein mopidy-youtube nasc newsflash notes-up nyxt odpdown onboard osmo pantheon.elementary-calendar pantheon.elementary-camera pantheon.elementary-capnet-assist pantheon.elementary-code pantheon.elementary-greeter pantheon.elementary-gsettings-schemas pantheon.elementary-music pantheon.elementary-onboarding pantheon.elementary-photos pantheon.elementary-session-settings pantheon.elementary-videos pantheon.extra-elementary-contracts pantheon.notes-up pantheon.switchboard-plug-a11y pantheon.switchboard-plug-onlineaccounts pantheon.switchboard-with-plugs pantheon.wingpanel-applications-menu pantheon.wingpanel-indicator-datetime pantheon.wingpanel-with-indicators parlatype picard pidgin pidgin-carbons pidgin-latex pidgin-mra pidgin-msn-pecan pidgin-opensteamworks pidgin-osd pidgin-otr pidgin-sipe pidgin-skypeweb pidgin-window-merge pidgin-xmpp-receipts pipelight pithos pitivi playonlinux portfolio pulseeffects purple-discord purple-facebook purple-hangouts purple-lurch purple-matrix purple-plugin-pack purple-slack purple-vk-plugin purple-xmpp-http-upload python37Packages.kicad python37Packages.wxPython_4_0 python37Packages.wxPython_4_1 python38Packages.kicad python38Packages.wxPython_4_0 python38Packages.wxPython_4_1 python39Packages.kicad python39Packages.wxPython_4_0 python39Packages.wxPython_4_1 pytrainer qgroundcontrol qt-video-wlr quilter quisk quodlibet quodlibet-full quodlibet-without-gst-plugins quodlibet-xine quodlibet-xine-full qutebrowser radiotray-ng rednotebook remmina run-scaled sayonara setzer shortwave skype4pidgin sound-juicer sparkleshare surf surf-display swt swt_jdk8 telegram-purple telepathy-farstream telepathy-gabble telepathy-haze termplay toxprpl tunefish tuxguitar ulauncher unoconv vala-language-server vimb-unwrapped vocal vokoscreen-ng vuze webkit2-sharp wine wine-staging wineWowPackages.full winetricks xfce.parole xiphos xpra yaxg
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
