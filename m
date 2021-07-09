From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: 21.1.1 -> 21.1.2
Date: Fri, 09 Jul 2021 20:26:19 +0000
Message-ID: <129759.c877438184@nixpkgs.nixlore.dev>
In-Reply-To: <129759@nixpkgs.nixlore.dev>
References: <129759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129759#issuecomment-877438184
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are more reverse dependencies then I expected. 

Here the result of `nixpkgs-review`:
```
34 packages marked as broken and skipped:
libsForQt512.kde-cli-tools libsForQt512.kdeplasma-addons libsForQt512.khotkeys libsForQt512.kinfocenter libsForQt512.kmenuedit libsForQt512.krohnkite libsForQt512.kwin libsForQt512.kwin-dynamic-workspaces libsForQt512.kwin-tiling libsForQt512.parachute libsForQt512.plasma-browser-integration libsForQt512.plasma-desktop libsForQt512.plasma-disks libsForQt512.plasma-workspace libsForQt512.powerdevil libsForQt512.systemsettings libsForQt514.kde-cli-tools libsForQt514.kdeplasma-addons libsForQt514.khotkeys libsForQt514.kinfocenter libsForQt514.kmenuedit libsForQt514.krohnkite libsForQt514.kwin libsForQt514.kwin-dynamic-workspaces libsForQt514.kwin-tiling libsForQt514.parachute libsForQt514.plasma-browser-integration libsForQt514.plasma-desktop libsForQt514.plasma-disks libsForQt514.plasma-workspace libsForQt514.powerdevil libsForQt514.systemsettings xmonad_log_applet xmonad_log_applet_gnome3

87 packages built:
adapta-gtk-theme cage cagebreak chrome-gnome-shell dwl fuzzel gnome.gdm gnome.gnome-applets gnome.gnome-control-center gnome.gnome-flashback gnome.gnome-initial-setup gnome.gnome-panel gnome.gnome-session gnome.gnome-shell gnome.gnome-terminal gnome.gnome-tweak-tool gnome.gpaste gnome.mutter gnome.mutter334 gnome.pomodoro gnomeExtensions.easyScreenCast gnomeExtensions.gsconnect gnomeExtensions.night-theme-switcher gnomeExtensions.system-monitor hikari kde-cli-tools kdeplasma-addons kdev-php kdev-python kdevelop kdevelop-unwrapped kinfocenter kmenuedit krohnkite kwin kwin-dynamic-workspaces kwin-tiling labwc libsForQt5.khotkeys libsForQt5.parachute plasma-browser-integration plasma-desktop libsForQt5.plasma-disks plasma-workspace powerdevil systemsettings monitor nwg-panel pantheon.elementary-greeter pantheon.elementary-gsettings-schemas pantheon.elementary-session-settings pantheon.gala pantheon.switchboard-plug-pantheon-shell pantheon.switchboard-with-plugs pantheon.wingpanel pantheon.wingpanel-applications-menu pantheon.wingpanel-indicator-bluetooth pantheon.wingpanel-indicator-datetime pantheon.wingpanel-indicator-keyboard pantheon.wingpanel-indicator-network pantheon.wingpanel-indicator-nightlight pantheon.wingpanel-indicator-notifications pantheon.wingpanel-indicator-power pantheon.wingpanel-indicator-session pantheon.wingpanel-indicator-sound pantheon.wingpanel-with-indicators phoc phosh qt-video-wlr river sway sway-contrib.grimshot sway-unwrapped tinywl wacomtablet waybar waybox wayfire wayfireApplications-unwrapped.wayfire wayfireApplications-unwrapped.wayfirePlugins.wf-shell wayfireApplications-unwrapped.wcm wbg wcm weston wio wlroots xwayland
```


I have tested with the nvidia driver and intel graphics on gnome.
