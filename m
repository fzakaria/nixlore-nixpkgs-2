From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: 0.3.23 -> 0.3.24
Date: Fri, 19 Mar 2021 23:19:21 +0000
Message-ID: <116811.c803186591@nixpkgs.nixlore.dev>
In-Reply-To: <116811@nixpkgs.nixlore.dev>
References: <116811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116811#issuecomment-803186591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116811` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- libsForQt512.xdg-desktop-portal-kde
- libsForQt514.xdg-desktop-portal-kde

1 package blacklisted:

- tests.nixos-functions.nixos-test

29 packages built:

- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- chrome-gnome-shell
- chromium
- firefox-esr-78-unwrapped (firefoxPackages.firefox-esr-78)
- xulrunner (firefox-unwrapped)
- gnome3.gnome-control-center (gnome3.gnome_control_center)
- gnome3.gnome-remote-desktop
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.gpaste
- gnome3.mutter
- gnome3.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gnomeExtensions.system-monitor
- libsForQt5.xdg-desktop-portal-kde (libsForQt515.xdg-desktop-portal-kde ,plasma5Packages.xdg-desktop-portal-kde)
- pantheon.elementary-session-settings
- pipewire
- pulseeffects-pw
- puppeteer-cli
- slimerjs
- ungoogled-chromium
- xdg-desktop-portal
- xdg-desktop-portal-gtk
- xdg-desktop-portal-wlr

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

adapta-gtk-theme:

warning: unclear-gpl
`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/data/themes/adapta/default.nix:45:5:
```
   |
45 |     license = with licenses; [ gpl2 cc-by-sa-30 ];
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
