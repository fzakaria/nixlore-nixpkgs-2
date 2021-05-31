From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tautulli: 2.6.8 -> 2.7.3
Date: Mon, 31 May 2021 13:31:26 +0000
Message-ID: <125087.c851494282@nixpkgs.nixlore.dev>
In-Reply-To: <125087@nixpkgs.nixlore.dev>
References: <125087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125087#issuecomment-851494282
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125087` at c9991f9d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tautulli

  2 suggestions:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/servers/tautulli/default.nix:1:25:
```
  |
1 | { lib, fetchFromGitHub, python, buildPythonApplication, bash, setuptools, wrapPython, makeWrapper }:
  |                         ^
```
- warning: unused-argument

Unused argument: `bash`.
Near pkgs/servers/tautulli/default.nix:1:57:
```
  |
1 | { lib, fetchFromGitHub, python, buildPythonApplication, bash, setuptools, wrapPython, makeWrapper }:
  |                                                         ^
```
--------

Result of `nixpkgs-review pr 125087` at c9991f9d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- tautulli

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
