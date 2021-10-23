From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pantheon updates 2021-10-22
Date: Sat, 23 Oct 2021 05:02:45 +0000
Message-ID: <142633.c950065796@nixpkgs.nixlore.dev>
In-Reply-To: <142633@nixpkgs.nixlore.dev>
References: <142633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142633#issuecomment-950065796
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 142633` at b79f88bf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages skipped due to time constraints:

- pantheon.elementary-greeter
- pantheon.elementary-photos
- pantheon.elementary-session-settings
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-indicator-datetime
- pantheon.wingpanel-indicator-network
- pantheon.wingpanel-with-indicators

  18 packages built successfully:

- monitor
- pantheon.appcenter
- pantheon.elementary-feedback
- pantheon.elementary-gtk-theme
- pantheon.elementary-onboarding
- pantheon.sideload
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.wingpanel
- pantheon.wingpanel-indicator-a11y
- pantheon.wingpanel-indicator-bluetooth
- pantheon.wingpanel-indicator-keyboard
- pantheon.wingpanel-indicator-nightlight
- pantheon.wingpanel-indicator-notifications
- pantheon.wingpanel-indicator-power
- pantheon.wingpanel-indicator-session
- pantheon.wingpanel-indicator-sound
- snippetpixie

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/pantheon/artwork/elementary-gtk-theme/default.nix:40:5:
```
   |
40 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 142633` at b79f88bf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages skipped due to time constraints:

- pantheon.elementary-greeter
- pantheon.elementary-session-settings
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators

  22 packages built successfully:

- elementary-planner
- monitor
- pantheon.appcenter
- pantheon.elementary-feedback
- pantheon.elementary-gtk-theme
- pantheon.elementary-onboarding
- pantheon.elementary-photos
- pantheon.sideload
- pantheon.switchboard-plug-pantheon-shell
- pantheon.switchboard-plug-power
- pantheon.wingpanel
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
- snippetpixie

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/pantheon/artwork/elementary-gtk-theme/default.nix:40:5:
```
   |
40 |     license = licenses.gpl3;
   |     ^
```
