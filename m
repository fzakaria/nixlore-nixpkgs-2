From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg: fix update generation
Date: Mon, 23 Nov 2020 21:27:47 +0000
Message-ID: <103710.r536858835@nixpkgs.nixlore.dev>
In-Reply-To: <103710@nixpkgs.nixlore.dev>
References: <103710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103710#pullrequestreview-536858835
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

going to validate whether xf86 is broken on current staging, if it is, I'll merge:
```
$ nixpkgs-review pr 103710 --eval local --package-regex 'x.*'
...
https://github.com/NixOS/nixpkgs/pull/103710
14 packages marked as broken and skipped:
xfce.xfce4-vala-panel-appmenu-plugin xmonad_log_applet xmonad_log_applet_gnome3 xorg.xf86videoark xorg.xf86videogeode xorg.xf86videoglide xorg.xf86videoi128 xorg.xf86videonewport xorg.xf86videos3virge xorg.xf86videosavage xorg.xf86videotga xorg.xf86videov4l xorg.xf86videovoodoo xorg.xf86videowsfb

1 package failed to build:
xorg.xf86videoopenchrome

150 packages built:
x11basic x11docker x2goclient x2goserver xarchiver xautoclick xca xcowsay xdg-desktop-portal xdg-desktop-portal-gtk xdg-desktop-portal-kde xdg-desktop-portal-wlr xdgmenumaker xdot xdotool xdragon xdummy xf86_input_cmt xf86_input_wacom xf86_video_nested xf86_video_nouveau xfce.catfish xfce.exo xfce.garcon xfce.gigolo xfce.gvfs xfce.libxfce4ui xfce.libxfce4util xfce.mousepad xfce.orage xfce.parole xfce.ristretto xfce.terminal xfce.thunar xfce.thunar-archive-plugin xfce.thunar-dropbox-plugin xfce.thunar-volman xfce.tumbler xfce.xfburn xfce.xfce4-appfinder xfce.xfce4-battery-plugin xfce.xfce4-clipman-plugin xfce.xfce4-cpufreq-plugin xfce.xfce4-cpugraph-plugin xfce.xfce4-datetime-plugin xfce.xfce4-dev-tools xfce.xfce4-dict xfce.xfce4-dockbarx-plugin xfce.xfce4-embed-plugin xfce.xfce4-eyes-plugin xfce.xfce4-fsguard-plugin xfce.xfce4-genmon-plugin xfce.xfce4-hardware-monitor-plugin xfce.xfce4-icon-theme xfce.xfce4-mailwatch-plugin xfce.xfce4-mpc-plugin xfce.xfce4-namebar-plugin xfce.xfce4-netload-plugin xfce.xfce4-notes-plugin xfce.xfce4-notifyd xfce.xfce4-panel xfce.xfce4-power-manager xfce.xfce4-pulseaudio-plugin xfce.xfce4-screenshooter xfce.xfce4-sensors-plugin xfce.xfce4-session xfce.xfce4-settings xfce.xfce4-systemload-plugin xfce.xfce4-taskmanager xfce.xfce4-timer-plugin xfce.xfce4-verve-plugin xfce.xfce4-volumed-pulse xfce.xfce4-weather-plugin xfce.xfce4-whiskermenu-plugin xfce.xfce4-windowck-plugin xfce.xfce4-xkb-plugin xfce.xfconf xfce.xfdashboard xfce.xfdesktop xfce.xfwm4 xflr5 xflux-gui xiccd xineLib xineUI xiphos xkbvalidate xkeyboard_config xmind xmloscopy xmonad_log_applet_mate xmonad_log_applet_xfce xneur xonotic xonotic-sdl-unwrapped xorg.setxkbmap xorg.xf86inputevdev xorg.xf86inputjoystick xorg.xf86inputkeyboard xorg.xf86inputlibinput xorg.xf86inputmouse xorg.xf86inputsynaptics xorg.xf86inputvmmouse xorg.xf86inputvoid xorg.xf86videoamdgpu xorg.xf86videoapm xorg.xf86videoast xorg.xf86videoati xorg.xf86videochips xorg.xf86videocirrus xorg.xf86videodummy xorg.xf86videofbdev xorg.xf86videoglint xorg.xf86videoi740 xorg.xf86videointel xorg.xf86videomach64 xorg.xf86videomga xorg.xf86videoneomagic xorg.xf86videonv xorg.xf86videoomap xorg.xf86videoqxl xorg.xf86videor128 xorg.xf86videorendition xorg.xf86videosiliconmotion xorg.xf86videosis xorg.xf86videosisusb xorg.xf86videosuncg6 xorg.xf86videosunffb xorg.xf86videosunleo xorg.xf86videotdfx xorg.xf86videotrident xorg.xf86videovboxvideo xorg.xf86videovesa xorg.xf86videovmware xorg.xf86videoxgi xorg.xinit xorg.xkbcomp xorg.xorgserver xournalpp xp-pen-g430 xpad xpra xprite-editor xrdp xscast xsuspender xvfb_run xwayland xxdiff xygrib
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
