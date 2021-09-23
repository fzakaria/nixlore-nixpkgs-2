From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.frozendict: 2.0.5 -> 2.0.6
Date: Thu, 23 Sep 2021 15:27:57 +0000
Message-ID: <139177.c925921109@nixpkgs.nixlore.dev>
In-Reply-To: <139177@nixpkgs.nixlore.dev>
References: <139177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139177#issuecomment-925921109
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139177` at f3302f3b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- markdown-anki-decks
- matrixcli
- octoprint
- python38Packages.canonicaljson
- python38Packages.frozendict
- python38Packages.genanki
- python38Packages.signedjson
- python39Packages.canonicaljson
- python39Packages.frozendict
- python39Packages.genanki
- python39Packages.signedjson

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/frozendict/default.nix:46:3:
```
   |
46 |   meta = with lib; {
   |   ^
```
- warning: unused-argument

Unused argument: `setuptoolsBuildHook`.
Near pkgs/development/python-modules/frozendict/default.nix:6:3:
```
  |
6 | , setuptoolsBuildHook
  |   ^
```
--------

Result of `nixpkgs-review pr 139177` at f3302f3b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages built successfully:

- markdown-anki-decks
- matrixcli
- octoprint
- python38Packages.canonicaljson
- python38Packages.frozendict
- python38Packages.genanki
- python38Packages.signedjson
- python39Packages.canonicaljson
- python39Packages.frozendict
- python39Packages.genanki
- python39Packages.signedjson

  2 suggestions:

- warning: unused-argument

Unused argument: `setuptoolsBuildHook`.
Near pkgs/development/python-modules/frozendict/default.nix:6:3:
```
  |
6 | , setuptoolsBuildHook
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/frozendict/default.nix:46:3:
```
   |
46 |   meta = with lib; {
   |   ^
```
