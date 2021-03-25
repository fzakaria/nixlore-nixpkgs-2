From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use stdenvNoCC when not building
Date: Thu, 25 Mar 2021 13:34:48 +0000
Message-ID: <117451.c806753233@nixpkgs.nixlore.dev>
In-Reply-To: <117451@nixpkgs.nixlore.dev>
References: <117451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117451#issuecomment-806753233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 117451` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  23 packages failed to build and are new build failures:

- blas: log was empty
- drawio: log was empty
- equilux-theme: log was empty
- factorio: log was empty
- freetube: log was empty
- i3-layout-manager: log was empty
- jicofo: log was empty
- jitsi-videobridge: log was empty
- macse: log was empty
- marwaita: log was empty
- marwaita-manjaro: log was empty
- marwaita-peppermint: log was empty
- marwaita-pop_os: log was empty
- marwaita-ubuntu: log was empty
- materia-theme: log was empty
- orchis: log was empty
- skeu: log was empty
- split2flac: log was empty
- steamcmd: log was empty
- streamlink-twitch-gui-bin: log was empty
- sway-contrib.grimshot: log was empty
- venta: log was empty
- wmic-bin: log was empty

51 packages built:

- albatross
- clearlooks-phenix
- diff-so-fancy
- docbook5_xsl
- dxx-rebirth
- exodus
- fish
- fzf-zsh
- git-extras
- git-filter-repo
- git-my
- git-radar
- git-reparent
- git-secrets
- git-standup
- git-sync
- git-test
- gitlab
- gitolite
- gnomeExtensions.appindicator
- gnomeExtensions.material-shell
- gnomeExtensions.noannoyance
- gnomeExtensions.paperwm
- gnomeExtensions.remove-dropdown-arrows
- gnomeExtensions.sound-output-device-chooser
- gradle-completion
- grocy
- jetty
- jitsi-meet
- lapack
- longview
- mpv
- mustache-spec
- numix-sx-gtk-theme
- profont
- pulseaudio-hsphfpd
- real_time_config_quick_scan
- redoflacs
- roundcube
- scheme-manpages
- scummvm
- sickbeard
- sickgear
- svn2git
- twemoji-color-font
- wallabag
- wireless-regdb
- yadm
- zplug
- zsh-bd
- zsh-you-should-use

----

> Install docs stage2 (Some(TargetSelection { triple: "x86_64-unknown-linux-gnu", file: None }))                                                                              > install: creating uninstall script at /nix/store/q55wlsifff7gv7kq1q8py9vmpac6d3mx-rustc-1.50.0/lib/rustlib/uninstall.sh                                                     > install: installing component 'rust-docs'                                                                                                                                   > building of '/nix/store/p258samwg4m5izy6wiy0krhz442cwkpa-rustc-1.50.0-doc', '/nix/store/q55wlsifff7gv7kq1q8py9vmpac6d3mx-rustc-1.50.0', '/nix/store/z7xwwliyi729ghp02qdlmnw3f84rhhpd-rustc-1.50.0-man' timed out after 600 seconds of silence
