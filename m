From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.19.3 -> 0.19.5
Date: Fri, 21 May 2021 08:13:44 +0000
Message-ID: <123874.c845753007@nixpkgs.nixlore.dev>
In-Reply-To: <123874@nixpkgs.nixlore.dev>
References: <123874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123874#issuecomment-845753007
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123874` at cda45656 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- rizin <https://gist.github.com/de401955cdfce40299283cd03aec7cd8>
- tree-sitter <https://gist.github.com/8da7ed4123c5ec584f98cb36b9ea1b5b>

  1 package skipped due to time constraints:

- cutter

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/tools/parsing/tree-sitter/default.nix:5:3:
```
  |
5 | , fetchurl
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123874` at cda45656 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- rizin <https://gist.github.com/6d0202dd3024705737e7b4961b26a397>
- tree-sitter <https://gist.github.com/e8091d8f83c0a21069e08ff1883681ae>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/tools/parsing/tree-sitter/default.nix:5:3:
```
  |
5 | , fetchurl
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
