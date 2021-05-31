From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] python3Packages.websockets: add patch for CVE-2018-1000518-redux
Date: Mon, 31 May 2021 16:40:53 +0000
Message-ID: <125098.c851592071@nixpkgs.nixlore.dev>
In-Reply-To: <125098@nixpkgs.nixlore.dev>
References: <125098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125098#issuecomment-851592071
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125098` at aba83e7f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages failed to build:

- appdaemon <https://gist.github.com/5a6feb42b2bdf42aaae962c1e65bf1ae>
- datasette <https://gist.github.com/f6f3752ab06fdbcb4b25de864e4f48c0> (python38Packages.datasette)
- python37Packages.iterm2 <https://gist.github.com/5097f7d0cea776b6d5950c056ba3f4dc>
- python37Packages.qasm2image <https://gist.github.com/7c7aafb145e9e76ea50c22d5042b702c>
- python37Packages.qiskit <https://gist.github.com/108d8527776571e8950c4b18e0caeb11>
- python38Packages.asgi-csrf <https://gist.github.com/cb26ce971b561e6c3a8bf165188bccf9>
- python38Packages.fastapi <https://gist.github.com/8c9c24e558f3b4d227572f3b0b4ab27f>
- python38Packages.iterm2 <https://gist.github.com/560f69107dc93921812be714d86689f8>
- python38Packages.qasm2image <https://gist.github.com/90249d344d8770e76fbafd841ce2c43e>
- python38Packages.qiskit <https://gist.github.com/d7f23c61fb1fb7c8615b05ef46434c91>
- python38Packages.starlette <https://gist.github.com/691e92abc98ebb14607c752a3b54b157>

  43 packages built successfully:

- cura
- gdbgui
- gns3-gui
- gns3-server
- google-music-scripts
- grab-site
- octoprint
- python37Packages.alerta-server
- python37Packages.asgi-csrf
- python37Packages.datasette
- python37Packages.discordpy
- python37Packages.entrance
- python37Packages.entrance-with-router-features
- python37Packages.fastapi
- python37Packages.flask-socketio
- python37Packages.google-music
- python37Packages.hbmqtt
- python37Packages.httpx
- python37Packages.python-engineio
- python37Packages.python-socketio
- python37Packages.qiskit-ibmq-provider
- python37Packages.sanic
- python37Packages.sanic-auth
- python37Packages.sentry-sdk
- python37Packages.starlette
- python37Packages.uvicorn
- python37Packages.websockets
- python38Packages.alerta-server
- python38Packages.discordpy
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.flask-socketio
- python38Packages.google-music
- python38Packages.hbmqtt
- python38Packages.httpx
- python38Packages.python-engineio
- python38Packages.python-socketio
- python38Packages.qiskit-ibmq-provider
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.sentry-sdk
- python38Packages.uvicorn
- python38Packages.websockets

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/websockets/default.nix:42:3:
```
   |
42 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/websockets/default.nix:6:3:
```
  |
6 | , pytest
  |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/websockets/default.nix:22:5:
```
   |
22 |     (fetchpatch {
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125098` at aba83e7f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- appdaemon <https://gist.github.com/0658ae7e197b4e0ed7dc0221b81994d9>
- datasette <https://gist.github.com/99bab5f28cba8fbee286d9aba3f7aa1c> (python38Packages.datasette)
- python37Packages.iterm2 <https://gist.github.com/d1ffef607a5195a015c0529a6f142847>
- python38Packages.asgi-csrf <https://gist.github.com/5eaf62d5d7a8b16d064fc220492a1dfd>
- python38Packages.fastapi <https://gist.github.com/63f4fbe0a037df4b9a7570af18e77655>
- python38Packages.iterm2 <https://gist.github.com/464a087b2e41ac274289ed7f1bb70aa0>
- python38Packages.starlette <https://gist.github.com/a97c1c525ca5f93bb9284b3085328f1b>

  47 packages built successfully:

- cura
- gdbgui
- gns3-gui
- gns3-server
- google-music-scripts
- grab-site
- octoprint
- python37Packages.alerta-server
- python37Packages.asgi-csrf
- python37Packages.datasette
- python37Packages.discordpy
- python37Packages.entrance
- python37Packages.entrance-with-router-features
- python37Packages.fastapi
- python37Packages.flask-socketio
- python37Packages.google-music
- python37Packages.hbmqtt
- python37Packages.httpx
- python37Packages.python-engineio
- python37Packages.python-socketio
- python37Packages.qasm2image
- python37Packages.qiskit
- python37Packages.qiskit-ibmq-provider
- python37Packages.sanic
- python37Packages.sanic-auth
- python37Packages.sentry-sdk
- python37Packages.starlette
- python37Packages.uvicorn
- python37Packages.websockets
- python38Packages.alerta-server
- python38Packages.discordpy
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.flask-socketio
- python38Packages.google-music
- python38Packages.hbmqtt
- python38Packages.httpx
- python38Packages.python-engineio
- python38Packages.python-socketio
- python38Packages.qasm2image
- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.sentry-sdk
- python38Packages.uvicorn
- python38Packages.websockets

  3 suggestions:

- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/websockets/default.nix:6:3:
```
  |
6 | , pytest
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/websockets/default.nix:42:3:
```
   |
42 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/websockets/default.nix:22:5:
```
   |
22 |     (fetchpatch {
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
