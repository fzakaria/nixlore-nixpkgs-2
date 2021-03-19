From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gremlinpython: 3.4.8 -> 3.4.10
Date: Fri, 19 Mar 2021 20:56:22 +0000
Message-ID: <116964.c803126963@nixpkgs.nixlore.dev>
In-Reply-To: <116964@nixpkgs.nixlore.dev>
References: <116964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116964#issuecomment-803126963
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116964` at ced63557 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.cassandra-driver <https://gist.github.com/5ccd5dd1e529d125b7271becf446ee68>
- python38Packages.gremlinpython <https://gist.github.com/07557a82ecd64c497bdbd1f92d396c61>
- python39Packages.cassandra-driver <https://gist.github.com/c83da710906cb3ecb7cbc1a7713d2388>
- python39Packages.gremlinpython <https://gist.github.com/859a29a64b70d6088b6e855d57864b34>

  4 suggestions:

- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/gremlinpython/default.nix:2:46:
```
  |
2 | , pytestCheckHook, pyhamcrest, pytestrunner, pytest
  |                                              ^
```
- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/gremlinpython/default.nix:1:61:
```
  |
1 | { stdenv, lib, buildPythonPackage, fetchFromGitHub, python, pythonOlder
  |                                                             ^
```
- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/gremlinpython/default.nix:1:53:
```
  |
1 | { stdenv, lib, buildPythonPackage, fetchFromGitHub, python, pythonOlder
  |                                                     ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/python-modules/gremlinpython/default.nix:1:3:
```
  |
1 | { stdenv, lib, buildPythonPackage, fetchFromGitHub, python, pythonOlder
  |   ^
```
--------

Result of `nixpkgs-review pr 116964` at a7e42129 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.cassandra-driver <https://gist.github.com/1ad8386d03db6ad5bf5b54f916d025d8>
- python38Packages.gremlinpython <https://gist.github.com/836b39d2dfd846636beadee8d85e5590>
- python39Packages.cassandra-driver <https://gist.github.com/5c71144b4ef0eb1b4268fa585a361572>
- python39Packages.gremlinpython <https://gist.github.com/78a98c6c55103b689252a5a42cc6f7b7>
