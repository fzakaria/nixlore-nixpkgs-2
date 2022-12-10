From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python3Packages.geopandas:_0.12.1_=E2=86=92_0.1?= =?utf-8?q?2.2?=
Date: Sat, 10 Dec 2022 21:08:48 +0000
Message-ID: <205546.c1345384880@nixpkgs.nixlore.dev>
In-Reply-To: <205546@nixpkgs.nixlore.dev>
References: <205546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205546#issuecomment-1345384880
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 205546` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.bsuite
- python310Packages.rlax
- python39Packages.bsuite
- python39Packages.rlax

  1 package failed to build:

- python39Packages.osmnx

  9 packages built:

- python310Packages.asf-search
- python310Packages.geopandas
- python310Packages.osmnx
- python310Packages.plotnine
- python310Packages.wktutils
- python39Packages.asf-search
- python39Packages.geopandas
- python39Packages.plotnine
- python39Packages.wktutils

`osmnx` fails due to `trio-websocket`.
