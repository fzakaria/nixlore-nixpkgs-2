From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Tue, 14 Sep 2021 19:31:54 +0000
Message-ID: <137838.c919453397@nixpkgs.nixlore.dev>
In-Reply-To: <137838@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#issuecomment-919453397
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137838` at 219b69d0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built successfully:

- openstackclient (python39Packages.python-openstackclient)
- python38Packages.osc-lib
- python38Packages.python-glanceclient
- python38Packages.python-heatclient
- python38Packages.python-manilaclient
- python38Packages.python-openstackclient
- python38Packages.python-swiftclient
- python38Packages.tempest
- python39Packages.osc-lib
- python39Packages.python-glanceclient
- python39Packages.python-heatclient
- python39Packages.python-manilaclient
- swiftclient (python39Packages.python-swiftclient)
- python39Packages.tempest

  1 suggestion:

- warning: unused-argument

Unused argument: `callPackage`.
Near pkgs/development/python-modules/python-manilaclient/default.nix:1:43:
```
  |
1 | { lib, buildPythonApplication, fetchPypi, callPackage
  |                                           ^
```
--------

Result of `nixpkgs-review pr 137838` at 672b3c7c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- openstackclient <https://gist.github.com/ceb4bee910884eca664c0b7594b87cb2> (python39Packages.python-openstackclient)
- python38Packages.osc-lib <https://gist.github.com/9448e93202040f6226d83c4e680f04b9>
- python38Packages.python-heatclient <https://gist.github.com/34ff3708e7e54edce8c465da4ceac6a7>
- python38Packages.python-ironicclient <https://gist.github.com/49e80aa77f648291267059caa68cc939>
- python38Packages.python-manilaclient <https://gist.github.com/a8f67b89961ea0d1e0489de4d3ccbbe5>
- python38Packages.python-openstackclient <https://gist.github.com/9a6a8f2d3c73758e21227c88267f4ffc>
- python38Packages.python-swiftclient <https://gist.github.com/67fd7cf86756ed5c4eead2d0c664b51a>
- python39Packages.osc-lib <https://gist.github.com/459faefa5d54ba9a9e0f4146624c215f>
- python39Packages.python-heatclient <https://gist.github.com/bc54efa0fa6c1b15eb92cc4bba1c2d14>
- python39Packages.python-ironicclient <https://gist.github.com/bc84b4f7f775e4ab443df4167cfce3a2>
- python39Packages.python-manilaclient <https://gist.github.com/431f5897728b0e8c610515c709690b73>
- swiftclient <https://gist.github.com/124c67e01acc23f9332c3f6adc8d2266> (python39Packages.python-swiftclient)

  4 packages built successfully:

- python38Packages.python-glanceclient
- python38Packages.tempest
- python39Packages.python-glanceclient
- python39Packages.tempest

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
