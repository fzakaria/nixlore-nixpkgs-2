From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] modemmanager: 1.14.2 -> 1.16.6
Date: Thu, 17 Jun 2021 16:32:36 +0000
Message-ID: <127235.c863388770@nixpkgs.nixlore.dev>
In-Reply-To: <127235@nixpkgs.nixlore.dev>
References: <127235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127235#issuecomment-863388770
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127235` at 3c85df57 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- spring
- springLobby

  45 packages failed to build:

- appgate-sdp <https://gist.github.com/bfdec977e16eda03caef298701ecd82c>
- clight <https://gist.github.com/4dd2c25f763f7c3e5ac563fbd0fec7aa>
- flatpak <https://gist.github.com/5e79a04897298489c343aaa91f799d6b>
- gammastep <https://gist.github.com/baf27f22eb123ea53bb7d1bd88596ef2>
- geoclue2 <https://gist.github.com/8dbddbeb687cac1dd05d1d94371f0b44>
- glib-networking <https://gist.github.com/ba9115b8f97213b560705bf52638ff78> (gnome.glib-networking ,gnome.glib_networking)
- gnome-network-displays <https://gist.github.com/c6b6970714fab9734a1ddd6435077ca4>
- gnome.gnome-clocks <https://gist.github.com/4b6dae1d184e27f116473f92627ab7dc>
- gnome.gnome-settings-daemon <https://gist.github.com/de460fbbd980fe805c90d912365bbaac> (gnome.gnome_settings_daemon)
- gnome.gnome-weather <https://gist.github.com/698f2a0bd943bbdc162cd85011648ee7>
- gnome.mutter334 <https://gist.github.com/bf0c2dbd331d27789fdc9a5bcbfe38c0> (pantheon.mutter)
- networkmanager-fortisslvpn <https://gist.github.com/eff42b129af7e3fdab2e63eeb74735a5> (gnome.networkmanager-fortisslvpn)
- networkmanager-iodine <https://gist.github.com/5cb03b7bf28195e85445f3fc14b84df2> (gnome.networkmanager-iodine)
- networkmanager-openconnect <https://gist.github.com/84bf3a8e4e1fb89fec8a565291dd0258> (gnome.networkmanager-openconnect)
- networkmanager-vpnc <https://gist.github.com/265c0223eba5a07720c4d394fba53a8a> (gnome.networkmanager-vpnc)
- networkmanagerapplet <https://gist.github.com/27e9a272aa1c9471b57e902eeef31eac> (gnome.networkmanagerapplet)
- libnma <https://gist.github.com/d03eec3cf958bc7b449c3050c193affc>
- libproxy <https://gist.github.com/779cc810cd1cad294a33f113d4449a33>
- libsForQt5.kdelibs4support <https://gist.github.com/893cbc01c9bf94c8b3f527ab46fee8cc> (libsForQt515.kdelibs4support ,plasma5Packages.kdelibs4support)
- libsForQt5.networkmanager-qt <https://gist.github.com/1553e0b90abb29214df017f481c7df5e> (libsForQt515.networkmanager-qt ,plasma5Packages.networkmanager-qt)
- libsForQt514.kdelibs4support <https://gist.github.com/3a507c6ea36bb01f9092b10f82a72b9e>
- modemmanager <https://gist.github.com/c12464549af55dbb07644109e103c3ab>
- networkmanager <https://gist.github.com/351bd6dca646eb06b2a2170492270ebe>
- networkmanager_dmenu <https://gist.github.com/0afa64ff46f28e6d398ed18c110547e7>
- ostree <https://gist.github.com/6c8191b99ae996608e59eda2fedaff83>
- pantheon.elementary-dpms-helper <https://gist.github.com/3faee6d03dd0b32caa6c8e9a4965c354>
- pantheon.elementary-settings-daemon <https://gist.github.com/27909757bb286975ab2b73337be3996f>
- pantheon.gala <https://gist.github.com/95e9c5465e40dad72e9142fa8dcda95c>
- pantheon.pantheon-agent-geoclue2 <https://gist.github.com/3f25abb7a5f83b70d5b0a25b932af7f3>
- pantheon.switchboard-plug-mouse-touchpad <https://gist.github.com/8c9a7cf2ab9f5055c967f0d7422b9e4c>
- pantheon.switchboard-plug-network <https://gist.github.com/b92e4c382bd317cbc1158b3d06c9b1db>
- pantheon.switchboard-plug-pantheon-shell <https://gist.github.com/17bad5665b59f669563672d59447c28d>
- pantheon.switchboard-plug-power <https://gist.github.com/aef3d98cb7c38d82486062aab68ae219>
- pantheon.wingpanel <https://gist.github.com/98115562151c2bfa1f2eefb83f4cf7a6>
- pantheon.wingpanel-indicator-bluetooth <https://gist.github.com/79c6b119261e3580c5af4156ac306a50>
- pantheon.wingpanel-indicator-keyboard <https://gist.github.com/e4cd2910caf6a71ee7cd6f552836df37>
- pantheon.wingpanel-indicator-network <https://gist.github.com/34be50be130ca9aaa003ad385fed1d2c>
- pantheon.wingpanel-indicator-nightlight <https://gist.github.com/9d26824b6dbb96e6838d388128edf5dd>
- pantheon.wingpanel-indicator-notifications <https://gist.github.com/5c7b6bafa4f6432b05cf7a0ae263fcf5>
- pantheon.wingpanel-indicator-power <https://gist.github.com/92229f12874e76e5bebcc8dd0b3cf31e>
- pantheon.wingpanel-indicator-session <https://gist.github.com/6e7ad0bc0e9c7620148f380b4147d3ea>
- pantheon.wingpanel-indicator-sound <https://gist.github.com/a8615dbb45a1483a77d6218198c2f4b6>
- python38Packages.python-dbusmock <https://gist.github.com/d0c9230ac10f8a33347218b0157f6a0a>
- redshift <https://gist.github.com/57ca2c930357f6ca8bbeb47b76f8c4c2>
- redshift-wlr <https://gist.github.com/bccc86a371cc9679221cce6169ddf4d8>

  339 packages skipped due to time constraints:

- adapta-gtk-theme
- almanah
- apostrophe
- arc-theme
- arx-libertatis
- asciidoc-full
- asciidoc-full-with-plugins
- astroid
- balsa
- bibata-cursors
- ...

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
