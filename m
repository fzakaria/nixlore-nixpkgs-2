From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf: 3.17.3 -> 3.18.0
Date: Thu, 16 Sep 2021 05:28:28 +0000
Message-ID: <138091.c920589787@nixpkgs.nixlore.dev>
In-Reply-To: <138091@nixpkgs.nixlore.dev>
References: <138091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138091#issuecomment-920589787
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138091` at 5ea11a23 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- libnats-c
- linuxKernel.packages.hardkernel_4_14.sysdig
- linuxPackages_hardkernel_latest.sysdig
- odpdown
- termplay

  4 packages failed to build:

- postgresqlPackages.cstore_fdw <https://gist.github.com/578ba3f4782e7a0b4754a3b617a1c4cb> (postgresql13Packages.cstore_fdw)
- python38Packages.mypy-protobuf <https://gist.github.com/a34496d0f430d98d65961f885c7d7a60>
- python39Packages.libarcus <https://gist.github.com/e648d7034ec1b6e24aef93db5269fe04>
- python39Packages.mypy-protobuf <https://gist.github.com/a105a1c7cb99ca708cf180105e7c25b2>

  1208 packages skipped due to time constraints:

- MIDIVisualizer
- adapta-gtk-theme
- alfis
- almanah
- amarok (amarok-kf5)
- anbox
- android-tools
- angelfish
- anki
- ankisyncd
- ...

  30 packages built successfully:

- charge-lnd
- grpc
- libphonenumber
- nanopb
- protobuf (protobuf3_18)
- protobufc
- python38Packages.google-cloud-audit-log
- python38Packages.googleapis-common-protos
- python38Packages.grpcio
- python38Packages.protobuf
- python38Packages.protobuf3-to-dict
- python38Packages.pycomfoconnect
- python38Packages.s2clientprotocol
- python38Packages.snakebite
- python39Packages.chainer
- python39Packages.google-cloud-audit-log
- python39Packages.googleapis-common-protos
- python39Packages.grpcio
- python39Packages.mysql-connector
- python39Packages.proto-plus
- python39Packages.protobuf
- python39Packages.protobuf3-to-dict
- python39Packages.pycomfoconnect
- python39Packages.python-axolotl
- python39Packages.s2clientprotocol
- python39Packages.snakebite
- python39Packages.tensorboard-plugin-profile
- quill
- riemann_c_client
- yara

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
