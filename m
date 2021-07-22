From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pybind11: 2.6.2 -> 2.7.0
Date: Thu, 22 Jul 2021 23:01:58 +0000
Message-ID: <130975.c885289691@nixpkgs.nixlore.dev>
In-Reply-To: <130975@nixpkgs.nixlore.dev>
References: <130975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130975#issuecomment-885289691
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130975` at 50c1329a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- ocropus
- odpdown
- opentsdb
- pig
- spark
- unifi-video

  1 package failed to build:

- python39Packages.gym <https://gist.github.com/c5750e40fc45af68921d9adf1a3deeb0>

  1006 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- ansible (ansible_2_11 ,python39Packages.ansible-core)
- ansible-lint (python39Packages.ansible-lint)
- ...

  26 packages built successfully:

- fop
- jre8
- liberation_ttf (liberation_ttf_v2)
- python38Packages.blspy
- python38Packages.clvm
- python38Packages.pybind11
- python39Packages.Keras
- python39Packages.blspy
- python39Packages.chiabip158
- python39Packages.chiapos
- python39Packages.chiavdf
- python39Packages.clvm
- python39Packages.clvm-tools
- python39Packages.ecos
- python39Packages.fastpair
- python39Packages.fonttools
- python39Packages.keras-preprocessing
- python39Packages.paramz
- python39Packages.pybind11
- python39Packages.pyqtgraph
- python39Packages.pyspice
- python39Packages.radio_beam
- python39Packages.scipy
- python39Packages.tadasets
- python39Packages.threadpoolctl
- xcfun

  1 suggestion:

- warning: unused-argument

Unused argument: `scipy`.
Near pkgs/development/python-modules/pybind11/default.nix:11:3:
```
   |
11 | , scipy
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
