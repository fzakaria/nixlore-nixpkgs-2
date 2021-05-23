From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libredirect: Fix redirects not working for subprocesses
Date: Sun, 23 May 2021 14:57:30 +0000
Message-ID: <124157.c846576241@nixpkgs.nixlore.dev>
In-Reply-To: <124157@nixpkgs.nixlore.dev>
References: <124157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124157#issuecomment-846576241
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124157` at 00c80aa1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gns3-server <https://gist.github.com/83ce4107fc421851b9ae791d74679830>

  8 packages skipped due to time constraints:

- citrix_workspace (citrix_workspace_21_03_0)
- citrix_workspace_20_04_0
- citrix_workspace_20_06_0
- citrix_workspace_20_09_0
- citrix_workspace_20_10_0
- citrix_workspace_20_12_0
- citrix_workspace_21_01_0
- home-assistant

  28 packages built successfully:

- alerta-server
- appdaemon
- cura
- gdbgui
- gns3-gui
- libredirect
- moodle-dl
- octoprint
- onionshare
- onionshare-gui
- python38Packages.aioambient
- python38Packages.cassandra-driver
- python38Packages.flask-socketio
- python38Packages.python-engineio
- python38Packages.python-engineio_3
- python38Packages.python-socketio
- python38Packages.python-socketio_4
- python38Packages.sentry-sdk
- python38Packages.simplisafe-python
- python39Packages.aioambient
- python39Packages.cassandra-driver
- python39Packages.flask-socketio
- python39Packages.python-engineio
- python39Packages.python-engineio_3
- python39Packages.python-socketio
- python39Packages.python-socketio_4
- python39Packages.sentry-sdk
- python39Packages.simplisafe-python

  4 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/build-support/libredirect/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/build-support/libredirect/default.nix:54:3:
```
   |
54 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/build-support/libredirect/default.nix:15:3:
```
   |
15 |   buildPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/build-support/libredirect/default.nix:54:3:
```
   |
54 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124157` at 00c80aa1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gns3-server <https://gist.github.com/606a5a3733b5cc028d30488f52aa2746>

  8 packages skipped due to time constraints:

- citrix_workspace (citrix_workspace_21_03_0)
- citrix_workspace_20_04_0
- citrix_workspace_20_06_0
- citrix_workspace_20_09_0
- citrix_workspace_20_10_0
- citrix_workspace_20_12_0
- citrix_workspace_21_01_0
- home-assistant

  35 packages built successfully:

- alerta-server
- appdaemon
- cura
- freeoffice
- gdbgui
- gns3-gui
- libredirect
- moodle-dl
- octoprint
- onionshare
- onionshare-gui
- python38Packages.aioambient
- python38Packages.cassandra-driver
- python38Packages.flask-socketio
- python38Packages.python-engineio
- python38Packages.python-engineio_3
- python38Packages.python-socketio
- python38Packages.python-socketio_4
- python38Packages.sentry-sdk
- python38Packages.simplisafe-python
- python39Packages.aioambient
- python39Packages.cassandra-driver
- python39Packages.flask-socketio
- python39Packages.python-engineio
- python39Packages.python-engineio_3
- python39Packages.python-socketio
- python39Packages.python-socketio_4
- python39Packages.sentry-sdk
- python39Packages.simplisafe-python
- softmaker-office
- sublime-merge
- sublime-merge-dev
- sublime3 (sublime3Packages.sublime3)
- sublime3-dev (sublime3Packages.sublime3-dev)
- teamspeak_client

  4 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/build-support/libredirect/default.nix:54:3:
```
   |
54 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/build-support/libredirect/default.nix:15:3:
```
   |
15 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/build-support/libredirect/default.nix:31:3:
```
   |
31 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/build-support/libredirect/default.nix:54:3:
```
   |
54 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
