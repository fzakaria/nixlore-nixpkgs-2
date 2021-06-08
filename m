From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.construct: Remove pytest-benchmark check dependency
Date: Tue, 08 Jun 2021 09:25:43 +0000
Message-ID: <126173.c856611811@nixpkgs.nixlore.dev>
In-Reply-To: <126173@nixpkgs.nixlore.dev>
References: <126173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126173#issuecomment-856611811
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126173` at 58f35a6a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- linuxPackages_hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- odpdown
- opentsdb
- pig
- spark

  2 packages failed to build:

- python39Packages.brotlipy <https://gist.github.com/8fc4e13b7d33d0ef588434d4c5bf0a67>
- python39Packages.construct <https://gist.github.com/ed4f9e488670a04c887e0da40625bff7>

  1175 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- amidst
- ansible (ansible_2_11 ,python38Packages.ansible-core)
- ...

  6 packages built successfully:

- python38Packages.brotlipy
- python38Packages.construct
- python38Packages.httpbin
- python38Packages.pytest-httpbin
- python38Packages.pytest-vcr
- python38Packages.vcrpy

  2 suggestions:

- warning: unused-argument

Unused argument: `six`.
Near pkgs/development/python-modules/construct/default.nix:2:3:
```
  |
2 | , six, pytestCheckHook, pytest-benchmark, numpy, arrow, ruamel_yaml
  |   ^
```
- warning: unused-argument

Unused argument: `pytest-benchmark`.
Near pkgs/development/python-modules/construct/default.nix:2:25:
```
  |
2 | , six, pytestCheckHook, pytest-benchmark, numpy, arrow, ruamel_yaml
  |                         ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
