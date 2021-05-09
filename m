From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.pika: add gevent to checkInputs"
Date: Sun, 09 May 2021 09:39:15 +0000
Message-ID: <122317.c835766185@nixpkgs.nixlore.dev>
In-Reply-To: <122317@nixpkgs.nixlore.dev>
References: <122317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122317#issuecomment-835766185
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122317` at 304f146d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.pika <https://gist.github.com/12d94f30ba7e98dcc42c14484e9074ae>
- python38Packages.pika-pool <https://gist.github.com/e40cf14f3bc7efe99b22cab0b4bd9b11>
- python39Packages.pika <https://gist.github.com/b31a10d5d754e7d2b8c511d3fc4b8958>
- python39Packages.pika-pool <https://gist.github.com/bb459c5a9358a2b2322ad4a78c1da2e9>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pika/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122317` at 304f146d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.pika <https://gist.github.com/b99fdfdb0bd433f1170819a8234f7e34>
- python38Packages.pika-pool <https://gist.github.com/3aab8f243fd57b98230a54063f0a03ea>
- python39Packages.pika <https://gist.github.com/4a757879393dd4e15bf02597df5619ac>
- python39Packages.pika-pool <https://gist.github.com/65d4878ff63374d9e5636bd6be68a94d>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pika/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
