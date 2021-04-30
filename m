From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] backblaze-b2: 2.1.0 -> 2.4.0
Date: Fri, 30 Apr 2021 09:58:03 +0000
Message-ID: <121250.c829984021@nixpkgs.nixlore.dev>
In-Reply-To: <121250@nixpkgs.nixlore.dev>
References: <121250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121250#issuecomment-829984021
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121250` at d347fca9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- backblaze-b2 <https://gist.github.com/1ca662effa0b2e9e2a02208a909f8f1e>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/development/tools/backblaze-b2/default.nix:1:3:
```
  |
1 | { fetchFromGitHub, lib, python3Packages, setuptools_scm }:
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121250` at d347fca9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- backblaze-b2 <https://gist.github.com/3030a6afa68afba1883e96aec9715c85>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchFromGitHub`.
Near pkgs/development/tools/backblaze-b2/default.nix:1:3:
```
  |
1 | { fetchFromGitHub, lib, python3Packages, setuptools_scm }:
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
