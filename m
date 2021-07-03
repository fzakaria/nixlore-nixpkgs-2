From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohomekit: 0.3.0 -> 0.4.1
Date: Sat, 03 Jul 2021 21:36:24 +0000
Message-ID: <129163.c873473671@nixpkgs.nixlore.dev>
In-Reply-To: <129163@nixpkgs.nixlore.dev>
References: <129163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129163#issuecomment-873473671
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129163` at 9e14053e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- home-assistant <https://gist.github.com/d374ff99fce944f2acb5c166b9a146e5>
- python38Packages.aiohomekit <https://gist.github.com/03bcf357dec1c989eb32f896eb1c0d12>
- python39Packages.aiohomekit <https://gist.github.com/89b8f20e95061fb539dd154ac695ca63>

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/aiohomekit/default.nix:8:3:
```
  |
8 | , pythonAtLeast
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129163` at 9e14053e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- home-assistant <https://gist.github.com/c26c33f052901c0cba24e0803dd87070>
- python38Packages.aiohomekit <https://gist.github.com/197cf6984439df5041fc67c78191dd7c>
- python39Packages.aiohomekit <https://gist.github.com/0b3f54b99550dd4ee21ac5e2d498f821>

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonAtLeast`.
Near pkgs/development/python-modules/aiohomekit/default.nix:8:3:
```
  |
8 | , pythonAtLeast
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
