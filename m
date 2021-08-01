From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mediapipe: init at 0.8.6
Date: Sun, 01 Aug 2021 04:53:24 +0000
Message-ID: <132275.c890450084@nixpkgs.nixlore.dev>
In-Reply-To: <132275@nixpkgs.nixlore.dev>
References: <132275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132275#issuecomment-890450084
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132275` at 32078e67 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.mediapipe <https://gist.github.com/603d49d284dc9c534c1f6523d02ff430>
- python39Packages.mediapipe <https://gist.github.com/0fca1187087373577575ec01387e91ed>

  1 suggestion:

- warning: unused-argument

Unused argument: `pkgs`.
Near pkgs/development/python-modules/mediapipe/default.nix:1:16:
```
  |
1 | { lib, stdenv, pkgs, buildPythonPackage, fetchPypi, autoPatchelfHook
  |                ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
