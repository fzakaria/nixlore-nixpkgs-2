From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-icon-theme: 5.3.1 -> 6.0.0
Date: Fri, 16 Jul 2021 11:00:26 +0000
Message-ID: <130352.c881363100@nixpkgs.nixlore.dev>
In-Reply-To: <130352@nixpkgs.nixlore.dev>
References: <130352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130352#issuecomment-881363100
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130352` at 1553200a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  73 packages built successfully:

- aesop
- arc-icon-theme
- beauty-line-icon-theme
- bookworm
- elementary-xfce-icon-theme
- faba-icon-theme
- faba-mono-icons
- flat-remix-icon-theme
- hashit
- luna-icons
- moka-icon-theme
- monitor
- nasc
- notejot
- pantheon.appcenter
- pantheon.elementary-calculator
- pantheon.elementary-calendar
- pantheon.elementary-camera
- pantheon.elementary-code
- pantheon.elementary-feedback
- pantheon.elementary-files
- pantheon.elementary-greeter
- pantheon.elementary-icon-theme
- pantheon.elementary-mail
- pantheon.elementary-music
- pantheon.elementary-onboarding
- pantheon.elementary-photos
- pantheon.elementary-screenshot-tool
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.elementary-terminal
- pantheon.elementary-videos
- pantheon.gala
- pantheon.sideload
- pantheon.switchboard
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-applications
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-datetime
- pantheon.switchboard-plug-display
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-notifications
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-printers
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-plug-sharing
- pantheon.switchboard-plug-sound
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
- papirus-icon-theme
- papirus-maia-icon-theme
- pop-icon-theme
- quilter
- regextester
- snippetpixie
- spice-up
- vocal

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix:68:5:
```
   |
68 |     maintainers = pantheon.maintainers;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix:66:5:
```
   |
66 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 130352` at 1553200a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  75 packages built successfully:

- aesop
- arc-icon-theme
- beauty-line-icon-theme
- bookworm
- elementary-planner
- elementary-xfce-icon-theme
- faba-icon-theme
- faba-mono-icons
- flat-remix-icon-theme
- hashit
- luna-icons
- moka-icon-theme
- monitor
- nasc
- notejot
- pantheon.appcenter
- pantheon.elementary-calculator
- pantheon.elementary-calendar
- pantheon.elementary-camera
- pantheon.elementary-code
- pantheon.elementary-feedback
- pantheon.elementary-files
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-icon-theme
- pantheon.elementary-mail
- pantheon.elementary-music
- pantheon.elementary-onboarding
- pantheon.elementary-photos
- pantheon.elementary-screenshot-tool
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.elementary-terminal
- pantheon.elementary-videos
- pantheon.gala
- pantheon.sideload
- pantheon.switchboard
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-plug-about
- pantheon.switchboard-plug-applications
- pantheon.switchboard-plug-bluetooth
- pantheon.switchboard-plug-datetime
- pantheon.switchboard-plug-display
- pantheon.switchboard-plug-keyboard
- pantheon.switchboard-plug-mouse-touchpad
- pantheon.switchboard-plug-network
- pantheon.switchboard-plug-notifications
- pantheon.switchboard-plug-onlineaccounts
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.switchboard-plug-printers
- pantheon.switchboard-plug-security-privacy
- pantheon.switchboard-plug-sharing
- pantheon.switchboard-plug-sound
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
- papirus-icon-theme
- papirus-maia-icon-theme
- pop-icon-theme
- quilter
- regextester
- snippetpixie
- spice-up
- vocal

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix:66:5:
```
   |
66 |     license = licenses.gpl3;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/pantheon/artwork/elementary-icon-theme/default.nix:68:5:
```
   |
68 |     maintainers = pantheon.maintainers;
   |     ^
```
