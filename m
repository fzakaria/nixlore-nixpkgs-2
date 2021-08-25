From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.parse-type: 0.5.2 -> 0.5.6
Date: Wed, 25 Aug 2021 09:23:35 +0000
Message-ID: <135646.c905333191@nixpkgs.nixlore.dev>
In-Reply-To: <135646@nixpkgs.nixlore.dev>
References: <135646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135646#issuecomment-905333191
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135646` at be4a2559 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages built successfully:

- python38Packages.behave
- python38Packages.cassandra-driver
- python38Packages.gremlinpython
- python38Packages.parse-type
- python38Packages.pytest-bdd
- python38Packages.python-docx
- python38Packages.radish-bdd
- python39Packages.behave
- python39Packages.cassandra-driver
- python39Packages.gremlinpython
- python39Packages.parse-type
- python39Packages.pytest-bdd
- python39Packages.python-docx
- python39Packages.radish-bdd
- terraform-compliance

--------

Result of `nixpkgs-review pr 135646` at d0abc6e5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages built successfully:

- python38Packages.behave
- python38Packages.cassandra-driver
- python38Packages.gremlinpython
- python38Packages.parse-type
- python38Packages.pytest-bdd
- python38Packages.python-docx
- python38Packages.radish-bdd
- python39Packages.behave
- python39Packages.cassandra-driver
- python39Packages.gremlinpython
- python39Packages.parse-type
- python39Packages.pytest-bdd
- python39Packages.python-docx
- python39Packages.radish-bdd
- terraform-compliance

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/parse-type/default.nix:6:3:
```
  |
6 | , pythonOlder
  |   ^
```
