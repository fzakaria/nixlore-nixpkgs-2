From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 3.15.5 -> 3.15.7
Date: Sat, 03 Apr 2021 05:02:51 +0000
Message-ID: <118378.c812812123@nixpkgs.nixlore.dev>
In-Reply-To: <118378@nixpkgs.nixlore.dev>
References: <118378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118378#issuecomment-812812123
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118378` at 86001ce7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  182 packages marked as broken and skipped:

- apostrophe
- chaps
- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- libnats-c
- libsForQt5.openbr
- libsForQt512.akonadi-calendar
- libsForQt512.akonadi-contacts
- libsForQt512.akonadi-import-wizard
- ...

  3 packages failed to build:

- pivxd <https://gist.github.com/37b0c6fa77b98dbf0539ca7664455a59>
- python38Packages.gpapi <https://gist.github.com/1207ac572dbdb3fa227876e1d149988f>
- python39Packages.gpapi <https://gist.github.com/6e655e87264462c1a2b869064efebdbb>

  886 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- amarok (amarok-kf5)
- anbox
- anki
- ankisyncd
- apache-airflow
- aravis
- areca
- ...

  38 packages built successfully:

- grpc
- libphonenumber
- nanopb
- opencv (opencv4)
- postgresqlPackages.cstore_fdw (postgresql11Packages.cstore_fdw)
- protobuf (protobuf3_15)
- protobufc
- python38Packages.PyChromecast
- python38Packages.aioesphomeapi
- python38Packages.googleapis-common-protos
- python38Packages.grpcio
- python38Packages.libarcus
- python38Packages.mypy-protobuf
- python38Packages.mysql-connector
- python38Packages.proto-plus
- python38Packages.protobuf
- python38Packages.protobuf3-to-dict
- python38Packages.pymumble
- python38Packages.s2clientprotocol
- python38Packages.snakebite
- python38Packages.tensorboard-plugin-profile
- python39Packages.PyChromecast
- python39Packages.aioesphomeapi
- python39Packages.googleapis-common-protos
- python39Packages.grpcio
- python39Packages.libarcus
- python39Packages.mypy-protobuf
- python39Packages.mysql-connector
- python39Packages.proto-plus
- python39Packages.protobuf
- python39Packages.protobuf3-to-dict
- python39Packages.pymumble
- python39Packages.s2clientprotocol
- python39Packages.snakebite
- python39Packages.tensorboard-plugin-profile
- riemann_c_client
- rubyPackages_3_0.cld3
- valhalla

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118378` at 86001ce7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  190 packages marked as broken and skipped:

- apostrophe
- clickhouse
- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- gtkd
- libnats-c
- libsForQt5.openbr
- libsForQt512.akonadi-calendar
- libsForQt512.akonadi-contacts
- ...

  3 packages failed to build:

- pivxd <https://gist.github.com/32c2856149ff41a7e5811cbbecb46882>
- python38Packages.gpapi <https://gist.github.com/5ce803ace0bf7fc19fcf38db8f355bd7>
- python39Packages.gpapi <https://gist.github.com/90cfacbf995ffa080d4a1fe8520eb4b3>

  751 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- anbox
- anki
- ankisyncd
- apache-airflow
- aravis
- astroid
- audio-recorder
- ...

  41 packages built successfully:

- buf
- criu
- crun
- grpc
- nanopb
- opencv (opencv4)
- postgresqlPackages.cstore_fdw (postgresql11Packages.cstore_fdw)
- protobuf (protobuf3_15)
- protobufc
- python38Packages.PyChromecast
- python38Packages.aioesphomeapi
- python38Packages.googleapis-common-protos
- python38Packages.grpcio
- python38Packages.grpcio-tools
- python38Packages.libarcus
- python38Packages.mypy-protobuf
- python38Packages.mysql-connector
- python38Packages.proto-plus
- python38Packages.protobuf
- python38Packages.protobuf3-to-dict
- python38Packages.pymumble
- python38Packages.s2clientprotocol
- python38Packages.snakebite
- python38Packages.tensorboard-plugin-profile
- python39Packages.PyChromecast
- python39Packages.aioesphomeapi
- python39Packages.googleapis-common-protos
- python39Packages.grpcio
- python39Packages.libarcus
- python39Packages.mypy-protobuf
- python39Packages.mysql-connector
- python39Packages.proto-plus
- python39Packages.protobuf
- python39Packages.protobuf3-to-dict
- python39Packages.pymumble
- python39Packages.s2clientprotocol
- python39Packages.snakebite
- python39Packages.tensorboard-plugin-profile
- riemann_c_client
- ttwatch
- valhalla

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
