From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pytomlpp: init at 0.3.5
Date: Mon, 10 May 2021 00:41:42 +0000
Message-ID: <122402.c835984364@nixpkgs.nixlore.dev>
In-Reply-To: <122402@nixpkgs.nixlore.dev>
References: <122402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122402#issuecomment-835984364
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122402` at 865f23ad run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pytomlpp <https://gist.github.com/4a7c8430e7605b9b99d279124d99378c>
- python39Packages.pytomlpp <https://gist.github.com/15e4203bf20a68c280e4fae46fc7a29c>

  1 suggestion:

- warning: python-imports-check-typo <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-imports-check-typo.md>

A likely typo in the `pythonImportCheck` argument was found. Did you mean `pythonImportsCheck`?

Near pkgs/development/python-modules/pytomlpp/default.nix:43:3:
```
   |
43 |   pythonImportCheck = [ "pytomlpp" ];
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122402` at 4f42fa48 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pytomlpp <https://gist.github.com/50b0d51895826d8a940ff8fca8a4b4a0>
- python39Packages.pytomlpp <https://gist.github.com/8ac119de7bb5f5536f942671b18a1a2c>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
