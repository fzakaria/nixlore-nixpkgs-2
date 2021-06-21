From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libdecsync: init at 1.7.1
Date: Mon, 21 Jun 2021 12:24:02 +0000
Message-ID: <127632.c864990993@nixpkgs.nixlore.dev>
In-Reply-To: <127632@nixpkgs.nixlore.dev>
References: <127632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127632#issuecomment-864990993
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127632` at 6f98f05c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- python38Packages.libdecsync (python39Packages.libdecsync)

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/libdecsync/default.nix:13:0:
```
   |
13 |     description = "libdecsync is a Python3 wrapper around libdecsync for synchronizing using DecSync";
   | ^
```
--------

Result of `nixpkgs-review pr 127632` at 6f98f05c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- python38Packages.libdecsync <https://gist.github.com/64f6dac13f2f605f258b593c725f7b81> (python39Packages.libdecsync)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
