From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: Fix authentication bypass vulnerability
Date: Thu, 03 Jun 2021 20:46:29 +0000
Message-ID: <125554.c854167426@nixpkgs.nixlore.dev>
In-Reply-To: <125554@nixpkgs.nixlore.dev>
References: <125554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125554#issuecomment-854167426
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125554` at 26ac1d5d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  41 packages marked as broken and skipped:

- airtame
- betaflight-configurator
- bless
- cassandra_2_1
- cassandra_2_2
- electron_3
- electron_4
- electron_5
- globalplatform
- gnuradio3_7Packages.gsm
- gppcscconnectionplugin
- gpshell
- impressive
- isabelle
- jboss
- nixui
- obs-ndi
- odpdown
- openems
- opentsdb
- pig
- polymake
- processing
- python38Packages.cnvkit
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.python-csxcad
- python38Packages.python-openems
- python39Packages.cnvkit
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.python-csxcad
- python39Packages.python-openems
- spark
- spring
- springLobby
- tlaps

  7 packages failed to build:

- gnokii <https://gist.github.com/1f1f3872224c11648c1876be063f37a2>
- libsForQt512.kauth <https://gist.github.com/3625c5e65e65308b98980c76b4b6b0a8>
- libsForQt512.kbookmarks <https://gist.github.com/55f81209d7bcc64f4d45d66726ca9fca>
- libsForQt512.kconfigwidgets <https://gist.github.com/401a905f4114e1f280f31b57385d3495>
- libsForQt512.kiconthemes <https://gist.github.com/ff9cc0bdd419a6452e2168d0a1de6bb4>
- libsForQt512.ktextwidgets <https://gist.github.com/ee5e48872fcf3646caa551570de7b93d>
- libsForQt512.kxmlgui <https://gist.github.com/22a082d6c494213804ae38bea90dab9d>

  1706 packages skipped due to time constraints:

- AusweisApp2
- DisnixWebService
- R
- abcl
- acsccid
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aerc
- afew
- ajour
- ...

  45 packages built successfully:

- accountsservice
- appgate-sdp
- electron (electron_13)
- electron_10
- geoclue2
- glib-networking (gnome.glib-networking ,gnome.glib_networking)
- gnome2.GConf
- gnupg (gnupg22)
- gpgme
- hexio
- libblockdev
- libproxy
- libsForQt5.kauth (libsForQt515.kauth ,plasma5Packages.kauth)
- libsForQt5.kbookmarks (libsForQt515.kbookmarks ,plasma5Packages.kbookmarks)
- libsForQt5.kconfigwidgets (libsForQt515.kconfigwidgets ,plasma5Packages.kconfigwidgets)
- libsForQt5.kiconthemes (libsForQt515.kiconthemes ,plasma5Packages.kiconthemes)
- libsForQt5.ktextwidgets (libsForQt515.ktextwidgets ,plasma5Packages.ktextwidgets)
- libsForQt5.kwallet (libsForQt515.kwallet ,plasma5Packages.kwallet)
- libsForQt5.kxmlgui (libsForQt515.kxmlgui ,plasma5Packages.kxmlgui)
- libsForQt5.polkit-qt (libsForQt515.polkit-qt ,plasma5Packages.polkit-qt)
- libsForQt5.qgpgme (libsForQt515.qgpgme ,plasma5Packages.qgpgme)
- libsForQt512.polkit-qt
- libsForQt514.kauth
- libsForQt514.kbookmarks
- libsForQt514.kconfigwidgets
- libsForQt514.kiconthemes
- libsForQt514.ktextwidgets
- libsForQt514.kwallet
- libsForQt514.kxmlgui
- libsForQt514.polkit-qt
- libsForQt514.qgpgme
- modemmanager
- networkmanager
- networkmanager_dmenu
- nice-dcv-client
- pantheon.elementary-default-settings
- pcsclite
- perl530Packages.pcscperl
- perl532Packages.pcscperl
- polkit
- python38Packages.pyscard
- python38Packages.xapp
- python39Packages.pyscard
- volume_key
- vscode

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
