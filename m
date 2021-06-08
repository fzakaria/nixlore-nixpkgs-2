From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-engineio: 4.0.0 -> 4.2.0
Date: Tue, 08 Jun 2021 09:56:28 +0000
Message-ID: <126186.c856633315@nixpkgs.nixlore.dev>
In-Reply-To: <126186@nixpkgs.nixlore.dev>
References: <126186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126186#issuecomment-856633315
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126186` at 237490eb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- home-assistant <https://gist.github.com/fb08d90746409efb72ca9bbb3b9e3455>
- python38Packages.aioambient <https://gist.github.com/b596a5b7e8e21a4fff6aaa7cdc590ba8>
- python38Packages.simplisafe-python <https://gist.github.com/e93453a463075a0bef789b35041b0bbb>
- python39Packages.aioambient <https://gist.github.com/135fefa1b90082f5554f63506a4ce62d>
- python39Packages.simplisafe-python <https://gist.github.com/bbf2d65a982a356dba7afa348405490e>

  9 packages built successfully:

- appdaemon
- onionshare
- onionshare-gui
- python38Packages.flask-socketio
- python38Packages.python-engineio
- python38Packages.python-socketio
- python39Packages.flask-socketio
- python39Packages.python-engineio
- python39Packages.python-socketio

  1 suggestion:

- warning: unused-argument

Unused argument: `six`.
Near pkgs/development/python-modules/python-engineio/default.nix:10:3:
```
   |
10 | , six
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126186` at 237490eb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- home-assistant <https://gist.github.com/2fbb0259b058d56c183cb25e50599bd5>
- python38Packages.aioambient <https://gist.github.com/36ff0fa424ab185f9bb8ecbc9180efd1>
- python38Packages.simplisafe-python <https://gist.github.com/b1b004e7d78373f3cbc563d8c52e2c26>
- python39Packages.aioambient <https://gist.github.com/cba85a0db52a62d6d34e1ade240a791e>
- python39Packages.simplisafe-python <https://gist.github.com/7af0ba9ac51de57aca001c0f3c5541f6>

  9 packages built successfully:

- appdaemon
- onionshare
- onionshare-gui
- python38Packages.flask-socketio
- python38Packages.python-engineio
- python38Packages.python-socketio
- python39Packages.flask-socketio
- python39Packages.python-engineio
- python39Packages.python-socketio

  1 suggestion:

- warning: unused-argument

Unused argument: `six`.
Near pkgs/development/python-modules/python-engineio/default.nix:10:3:
```
   |
10 | , six
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
