From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Updates for Home Assistant 2021.7.2
Date: Tue, 13 Jul 2021 00:42:58 +0000
Message-ID: <130055.c878690994@nixpkgs.nixlore.dev>
In-Reply-To: <130055@nixpkgs.nixlore.dev>
References: <130055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130055#issuecomment-878690994
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130055` at d4563d96 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- home-assistant <https://gist.github.com/b164a72cb0e18572edf3dad0a833c0c5>
- python38Packages.pywemo <https://gist.github.com/3c1700062d46f2d70b662e3601cb594f>
- python39Packages.pywemo <https://gist.github.com/b2317fdd313c0c0a1501acbb11ea18e3>

  12 packages built successfully:

- python38Packages.aiohomekit
- python38Packages.pyhaversion
- python38Packages.pyinsteon
- python38Packages.pymazda
- python38Packages.pysonos
- python38Packages.zwave-js-server-python
- python39Packages.aiohomekit
- python39Packages.pyhaversion
- python39Packages.pyinsteon
- python39Packages.pymazda
- python39Packages.pysonos
- python39Packages.zwave-js-server-python

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/aiohomekit/default.nix:9:3:
```
  |
9 | , pythonAtLeast
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130055` at d4563d96 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- home-assistant <https://gist.github.com/141a1af750c59f5aee43a47b0a83f7d6>
- python38Packages.pywemo <https://gist.github.com/5fdfced662f890cedef14d9ef0f47831>

  13 packages built successfully:

- python38Packages.aiohomekit
- python38Packages.pyhaversion
- python38Packages.pyinsteon
- python38Packages.pymazda
- python38Packages.pysonos
- python38Packages.zwave-js-server-python
- python39Packages.aiohomekit
- python39Packages.pyhaversion
- python39Packages.pyinsteon
- python39Packages.pymazda
- python39Packages.pysonos
- python39Packages.pywemo
- python39Packages.zwave-js-server-python

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/aiohomekit/default.nix:9:3:
```
  |
9 | , pythonAtLeast
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
