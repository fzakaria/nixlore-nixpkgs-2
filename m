From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tautulli: 2.6.1 -> 2.6.8
Date: Tue, 09 Mar 2021 22:30:43 +0000
Message-ID: <115628.c794543360@nixpkgs.nixlore.dev>
In-Reply-To: <115628@nixpkgs.nixlore.dev>
References: <115628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115628#issuecomment-794543360
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115628` at de716d71 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tautulli <https://gist.github.com/d5f0ba60286d5f42577e87a7979438e1>

  2 suggestions:

- warning: unused-argument

Unused argument: `bash`.
Near pkgs/servers/tautulli/default.nix:1:57:
```
  |
1 | { lib, fetchFromGitHub, python, buildPythonApplication, bash, setuptools, wrapPython, makeWrapper }:
  |                                                         ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/servers/tautulli/default.nix:1:25:
```
  |
1 | { lib, fetchFromGitHub, python, buildPythonApplication, bash, setuptools, wrapPython, makeWrapper }:
  |                         ^
```
