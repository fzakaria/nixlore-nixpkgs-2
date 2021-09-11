From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.eventlet: activate tests, add SuperSandro2000 as maintainer
Date: Sat, 11 Sep 2021 00:47:12 +0000
Message-ID: <137280.c917306614@nixpkgs.nixlore.dev>
In-Reply-To: <137280@nixpkgs.nixlore.dev>
References: <137280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137280#issuecomment-917306614
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137280` at 7def23db run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- home-assistant <https://gist.github.com/ecaa2b8eedc7d4477889d4844b05bc83>
- zk-shell <https://gist.github.com/91e75a14666d9bb84e89bc1b4a749a34>

  20 packages built successfully:

- appdaemon
- gdbgui
- onionshare
- onionshare-gui
- python38Packages.aioambient
- python38Packages.cassandra-driver
- python38Packages.eventlet
- python38Packages.flask-socketio
- python38Packages.kazoo
- python38Packages.python-engineio
- python38Packages.python-socketio
- python38Packages.zake
- python39Packages.aioambient
- python39Packages.cassandra-driver
- python39Packages.eventlet
- python39Packages.flask-socketio
- python39Packages.kazoo
- python39Packages.python-engineio
- python39Packages.python-socketio
- python39Packages.zake

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
