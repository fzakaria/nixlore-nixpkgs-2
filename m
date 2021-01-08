From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy: init at 1.16.2
Date: Fri, 08 Jan 2021 12:45:30 +0000
Message-ID: <108741.c756737541@nixpkgs.nixlore.dev>
In-Reply-To: <108741@nixpkgs.nixlore.dev>
References: <108741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108741#issuecomment-756737541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108741` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

13 packages marked as broken and skipped:

- bazel-watcher
- python37Packages.baselines
- python37Packages.graph_nets
- python37Packages.mask-rcnn
- python37Packages.optuna
- python37Packages.rl-coach
- python38Packages.baselines
- python38Packages.graph_nets
- python38Packages.mask-rcnn
- python38Packages.optuna
- python38Packages.rl-coach
- python39Packages.baselines
- python39Packages.graph_nets

  29 packages failed to build and are new build failures:

- bazel-remote: log https://termbin.com/kzun <https://termbin.com/kzun>
- python37Packages.arviz: log was empty
- python37Packages.edward: log was empty
- python37Packages.pymc3: log was empty
- python37Packages.tensorflow: log was empty
- (python37Packages.tensorflow-build: log was empty
- ,python37Packages.tensorflow-build_2: log was empty
- ,python37Packages.tensorflowWithoutCuda: log was empty
- ,python37Packages.tensorflow_2): log was empty
- python37Packages.tensorflow-probability: log was empty
- python37Packages.tflearn: log was empty
- python38Packages.arviz: log was empty
- python38Packages.edward: log was empty
- python38Packages.pymc3: log was empty
- python38Packages.tensorflow: log was empty
- (python38Packages.tensorflow-build: log was empty
- ,python38Packages.tensorflow-build_2: log was empty
- ,python38Packages.tensorflowWithoutCuda: log was empty
- ,python38Packages.tensorflow_2): log was empty
- python38Packages.tensorflow-probability: log was empty
- python38Packages.tflearn: log was empty
- python39Packages.edward: log was empty
- python39Packages.tensorflow: log was empty
- (python39Packages.tensorflow-build: log was empty
- ,python39Packages.tensorflow-build_2: log was empty
- ,python39Packages.tensorflowWithoutCuda: log was empty
- ,python39Packages.tensorflow_2): log was empty
- python39Packages.tensorflow-probability: log was empty
- python39Packages.tflearn: log was empty
