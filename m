From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.rasterio:_1.1.5_=E2=86=92_1.2.6?=
Date: Tue, 18 May 2021 22:35:41 +0000
Message-ID: <123589.c843612323@nixpkgs.nixlore.dev>
In-Reply-To: <123589@nixpkgs.nixlore.dev>
References: <123589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123589#issuecomment-843612323
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123589` at debff1d0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.rasterio <https://gist.github.com/d73ec1125e0f52275801c2ed715e9143>
- python39Packages.rasterio <https://gist.github.com/970b06fbc58878e017083b0b4f2cf6c2>

  1 suggestion:

- warning: unused-argument

Unused argument: `packaging`.
Near pkgs/development/python-modules/rasterio/default.nix:4:22:
```
  |
4 | , pytest, pytestcov, packaging, hypothesis, boto3
  |                      ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123589` at 42d1f45d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.rasterio <https://gist.github.com/68dd56cc5dd5932982c3844e0c1f0e0d>
- python39Packages.rasterio <https://gist.github.com/5980660ced912090442cf78f77d37432>

  1 package built successfully:

- tests.trivial

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
