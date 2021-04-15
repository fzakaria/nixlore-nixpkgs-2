From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: 3.15.7 -> 3.15.8
Date: Thu, 15 Apr 2021 22:12:56 +0000
Message-ID: <119574.c820761909@nixpkgs.nixlore.dev>
In-Reply-To: <119574@nixpkgs.nixlore.dev>
References: <119574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119574#issuecomment-820761909
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119574` at cec8914f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  193 packages marked as broken and skipped:

- clickhouse
- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- gtkd
- libnats-c
- libsForQt5.openbr
- libsForQt512.akonadi-calendar
- libsForQt512.akonadi-contacts
- libsForQt512.akonadi-import-wizard
- ...

  2 packages failed to build:

- python38Packages.gpapi <https://gist.github.com/474d67b2e4c51e3680165d23051aff29>
- python39Packages.gpapi <https://gist.github.com/3433b9c5dd852f434b40186b374b1826>

  770 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- anbox
- anki
- ankisyncd
- apache-airflow
- apkid
- apostrophe
- aravis
- ...

  32 packages built successfully:

- criu
- grpc
- nanopb
- protobuf (protobuf3_15)
- protobufc
- python38Packages.PyChromecast
- python38Packages.aioesphomeapi
- python38Packages.googleapis-common-protos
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

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 119574` at cec8914f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  185 packages marked as broken and skipped:

- chaps
- gnome3.gnome-books
- gnome3.gnome-documents
- gnunet-gtk
- libnats-c
- libsForQt5.openbr
- libsForQt512.akonadi-calendar
- libsForQt512.akonadi-contacts
- libsForQt512.akonadi-import-wizard
- libsForQt512.akonadiconsole
- ...

  2 packages failed to build:

- python38Packages.gpapi <https://gist.github.com/6d5c9bd54791e4eb956769a70b1a67e6>
- python39Packages.gpapi <https://gist.github.com/5829f85d1a40761b71ba41bebc5c7b39>

  906 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- almanah
- amarok (amarok-kf5)
- anbox
- angelfish
- anki
- ankisyncd
- apache-airflow
- apkid
- ...

  33 packages built successfully:

- grpc
- libphonenumber
- nanopb
- protobuf (protobuf3_15)
- protobufc
- python38Packages.PyChromecast
- python38Packages.aioesphomeapi
- python38Packages.googleapis-common-protos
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

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
