From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cozy: 0.7.2 -> 1.0.3
Date: Sun, 25 Jul 2021 17:39:10 +0000
Message-ID: <131467.c886234817@nixpkgs.nixlore.dev>
In-Reply-To: <131467@nixpkgs.nixlore.dev>
References: <131467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131467#issuecomment-886234817
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131467` at 44c5985c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- envelope <https://gist.github.com/95042ac9c7c95f64563bb8d17fbb0a57>

  88 packages built successfully:

- aesop
- agenda
- akira-unstable
- appeditor
- bookworm
- cipher
- cozy
- elementary-planner
- ephemeral
- fondo
- formatter
- gnonograms
- hashit
- ideogram
- khronos
- minder
- monitor
- nasc
- notejot
- notes-up
- olifant
- pantheon.appcenter
- pantheon.elementary-calculator
- pantheon.elementary-calendar
- pantheon.elementary-camera
- pantheon.elementary-capnet-assist
- pantheon.elementary-code
- pantheon.elementary-feedback
- pantheon.elementary-files
- pantheon.elementary-greeter
- pantheon.elementary-gsettings-schemas
- pantheon.elementary-mail
- pantheon.elementary-music
- pantheon.elementary-notifications
- pantheon.elementary-onboarding
- pantheon.elementary-photos
- pantheon.elementary-screenshot-tool
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.elementary-terminal
- pantheon.elementary-videos
- pantheon.gala
- pantheon.granite
- pantheon.notes-up
- pantheon.pantheon-agent-polkit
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
- ping
- quilter
- regextester
- sequeler
- snippetpixie
- spice-up
- taxi
- timetable
- tootle
- torrential
- vocal

  2 suggestions:

- warning: unused-argument

Unused argument: `file`.
Near pkgs/applications/audio/cozy-audiobooks/default.nix:13:3:
```
   |
13 | , file
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/pantheon/granite/default.nix:70:5:
```
   |
70 |     maintainers = pantheon.maintainers;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131467` at 44c5985c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- envelope <https://gist.github.com/b143128b2e82464332a884391d197c31>

  83 packages built successfully:

- aesop
- agenda
- akira-unstable
- appeditor
- bookworm
- cipher
- cozy
- ephemeral
- fondo
- formatter
- gnonograms
- hashit
- ideogram
- khronos
- minder
- monitor
- nasc
- notejot
- notes-up
- pantheon.appcenter
- pantheon.elementary-calculator
- pantheon.elementary-calendar
- pantheon.elementary-camera
- pantheon.elementary-capnet-assist
- pantheon.elementary-code
- pantheon.elementary-feedback
- pantheon.elementary-files
- pantheon.elementary-greeter
- pantheon.elementary-mail
- pantheon.elementary-music
- pantheon.elementary-notifications
- pantheon.elementary-onboarding
- pantheon.elementary-photos
- pantheon.elementary-screenshot-tool
- pantheon.elementary-session-settings
- pantheon.elementary-shortcut-overlay
- pantheon.elementary-terminal
- pantheon.elementary-videos
- pantheon.gala
- pantheon.granite
- pantheon.notes-up
- pantheon.pantheon-agent-polkit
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
- ping
- quilter
- regextester
- sequeler
- snippetpixie
- spice-up
- taxi
- torrential
- vocal

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/pantheon/granite/default.nix:70:5:
```
   |
70 |     maintainers = pantheon.maintainers;
   |     ^
```
- warning: unused-argument

Unused argument: `file`.
Near pkgs/applications/audio/cozy-audiobooks/default.nix:13:3:
```
   |
13 | , file
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
