From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.behave: disable tests
Date: Tue, 11 May 2021 12:57:14 +0000
Message-ID: <122577.c838427252@nixpkgs.nixlore.dev>
In-Reply-To: <122577@nixpkgs.nixlore.dev>
References: <122577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122577#issuecomment-838427252
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122577` at 3da66069 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nrfutil <https://gist.github.com/04a550c9e3a91106fa0e6ba375e1cd3c>

  4 packages built successfully:

- python38Packages.behave
- python38Packages.python-docx
- python39Packages.behave
- python39Packages.python-docx

  5 suggestions:

- warning: unused-argument

Unused argument: `mock`.
Near pkgs/development/python-modules/behave/default.nix:3:20:
```
  |
3 | , pytestCheckHook, mock, pathpy, pyhamcrest, pytest-html
  |                    ^
```
- warning: unused-argument

Unused argument: `pytest-html`.
Near pkgs/development/python-modules/behave/default.nix:3:46:
```
  |
3 | , pytestCheckHook, mock, pathpy, pyhamcrest, pytest-html
  |                                              ^
```
- warning: unused-argument

Unused argument: `pyhamcrest`.
Near pkgs/development/python-modules/behave/default.nix:3:34:
```
  |
3 | , pytestCheckHook, mock, pathpy, pyhamcrest, pytest-html
  |                                  ^
```
- warning: unused-argument

Unused argument: `pathpy`.
Near pkgs/development/python-modules/behave/default.nix:3:26:
```
  |
3 | , pytestCheckHook, mock, pathpy, pyhamcrest, pytest-html
  |                          ^
```
- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/behave/default.nix:3:3:
```
  |
3 | , pytestCheckHook, mock, pathpy, pyhamcrest, pytest-html
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122577` at 3da66069 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nrfutil <https://gist.github.com/fceef6430fee95ac5e9b944610712547>

  4 packages built successfully:

- python38Packages.behave
- python38Packages.python-docx
- python39Packages.behave
- python39Packages.python-docx

  5 suggestions:

- warning: unused-argument

Unused argument: `pytestCheckHook`.
Near pkgs/development/python-modules/behave/default.nix:3:3:
```
  |
3 | , pytestCheckHook, mock, pathpy, pyhamcrest, pytest-html
  |   ^
```
- warning: unused-argument

Unused argument: `mock`.
Near pkgs/development/python-modules/behave/default.nix:3:20:
```
  |
3 | , pytestCheckHook, mock, pathpy, pyhamcrest, pytest-html
  |                    ^
```
- warning: unused-argument

Unused argument: `pyhamcrest`.
Near pkgs/development/python-modules/behave/default.nix:3:34:
```
  |
3 | , pytestCheckHook, mock, pathpy, pyhamcrest, pytest-html
  |                                  ^
```
- warning: unused-argument

Unused argument: `pytest-html`.
Near pkgs/development/python-modules/behave/default.nix:3:46:
```
  |
3 | , pytestCheckHook, mock, pathpy, pyhamcrest, pytest-html
  |                                              ^
```
- warning: unused-argument

Unused argument: `pathpy`.
Near pkgs/development/python-modules/behave/default.nix:3:26:
```
  |
3 | , pytestCheckHook, mock, pathpy, pyhamcrest, pytest-html
  |                          ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
