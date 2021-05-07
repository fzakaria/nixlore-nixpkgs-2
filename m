From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf: 3.15.7 -> 3.16.0
Date: Fri, 07 May 2021 02:49:02 +0000
Message-ID: <121973.c834020589@nixpkgs.nixlore.dev>
In-Reply-To: <121973@nixpkgs.nixlore.dev>
References: <121973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121973#issuecomment-834020589
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121973` at d4a8774e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  185 packages marked as broken and skipped:

- chaps
- gnome3.gnome-books
- gnome3.gnome-documents
- hydrus
- libnats-c
- libsForQt5.openbr
- libsForQt512.akonadi-calendar
- libsForQt512.akonadi-contacts
- libsForQt512.akonadi-import-wizard
- libsForQt512.akonadiconsole
- ...

  1 package failed to build:

- python38Packages.gpapi <https://gist.github.com/d7bfac617ca16142988c9e69ce12822d>

  930 packages skipped due to time constraints:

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

  35 packages built successfully:

- criu
- grpc
- libphonenumber
- nanopb
- postgresqlPackages.cstore_fdw (postgresql11Packages.cstore_fdw)
- protobuf (protobuf3_16)
- protobufc
- python38Packages.PyChromecast
- python38Packages.aioesphomeapi
- python38Packages.google-api-core
- python38Packages.googleapis-common-protos
- python38Packages.grpcio
- python38Packages.libarcus
- python38Packages.mypy-protobuf
- python38Packages.mysql-connector
- python38Packages.proto-plus
- python38Packages.protobuf
- python38Packages.protobuf3-to-dict
- python38Packages.pycomfoconnect
- python38Packages.pymumble
- python38Packages.python-axolotl
- python38Packages.s2clientprotocol
- python38Packages.snakebite
- python38Packages.tensorboard-plugin-profile
- python39Packages.googleapis-common-protos
- python39Packages.grpcio
- python39Packages.mypy-protobuf
- python39Packages.mysql-connector
- python39Packages.protobuf
- python39Packages.protobuf3-to-dict
- python39Packages.pycomfoconnect
- python39Packages.s2clientprotocol
- python39Packages.snakebite
- riemann_c_client
- yara

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
