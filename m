From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatbuffers: unbreak with gcc10
Date: Tue, 05 Jan 2021 21:21:36 +0000
Message-ID: <108415.c754906632@nixpkgs.nixlore.dev>
In-Reply-To: <108415@nixpkgs.nixlore.dev>
References: <108415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108415#issuecomment-754906632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108415` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

24 packages marked as broken and skipped:

- kodiPlugins.inputstream-adaptive
- kodiPlugins.joystick
- kodiPlugins.pvr-hdhomerun
- kodiPlugins.pvr-hts
- kodiPlugins.pvr-iptvsimple
- kodiPlugins.steam-controller
- kodiPlugins.vfs-libarchive
- kodiPlugins.vfs-sftp
- python37Packages.arviz
- python37Packages.baselines
- python37Packages.edward
- python37Packages.graph_nets
- python37Packages.mask-rcnn
- python37Packages.optuna
- python37Packages.pymc3
- python37Packages.rl-coach
- python37Packages.tensorflow
- python37Packages.tensorflow-build
- python37Packages.tensorflow-build_1
- python37Packages.tensorflow-probability
- python37Packages.tensorflowWithoutCuda
- python37Packages.tensorflow_1
- python37Packages.tflearn
- python38Packages.mask-rcnn

  16 packages failed to build and are new build failures:

- python37Packages.datasets: log was empty
- python37Packages.google_cloud_bigquery: log was empty
- python37Packages.ibis-framework: log was empty
- python37Packages.intake: log was empty
- python37Packages.pyarrow: log was empty
- python37Packages.tensorflow_2: log was empty
- (python37Packages.tensorflow-build_2): log was empty
- python38Packages.datasets: log was empty
- python38Packages.google_cloud_bigquery: log was empty
- python38Packages.intake: log was empty
- python38Packages.pyarrow: log was empty
- python38Packages.tensorflow_2: log was empty
- (python38Packages.tensorflow-build_2): log was empty
- python39Packages.tensorflow_2: log was empty
- (python39Packages.tensorflow-build_2): log was empty
- tts: log was empty

2 packages built:

- arrow-cpp
- flatbuffers
