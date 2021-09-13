From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.postorius: 1.3.4 -> 1.3.5
Date: Mon, 13 Sep 2021 15:28:52 +0000
Message-ID: <137656.c918310031@nixpkgs.nixlore.dev>
In-Reply-To: <137656@nixpkgs.nixlore.dev>
References: <137656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137656#issuecomment-918310031
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137656` at 373ad63b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- mailman-web <https://gist.github.com/b282b3113352ca06a94680a16cbce59c> (python39Packages.mailman-web)
- python38Packages.mailman-web <https://gist.github.com/4447ad05a74cef5c348ea748e0347c48>

  2 packages built successfully:

- python38Packages.postorius
- python39Packages.postorius

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/mail/mailman/postorius.nix:24:0:
```
   |
24 |     description = "Web-based user interface for managing GNU Mailman";
   | ^
```
- warning: unused-argument

Unused argument: `mailmanclient`.
Near pkgs/servers/mail/mailman/postorius.nix:2:20:
```
  |
2 | , django-mailman3, mailmanclient, readme_renderer
  |                    ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137656` at 373ad63b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- mailman-web <https://gist.github.com/1eaf62ee81d4bcdaeadde9ce115ec6ab> (python39Packages.mailman-web)
- python38Packages.mailman-web <https://gist.github.com/77e9fd77ecd7a9dc436ef49614e17b78>

  2 packages built successfully:

- python38Packages.postorius
- python39Packages.postorius

  2 suggestions:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/servers/mail/mailman/postorius.nix:24:0:
```
   |
24 |     description = "Web-based user interface for managing GNU Mailman";
   | ^
```
- warning: unused-argument

Unused argument: `mailmanclient`.
Near pkgs/servers/mail/mailman/postorius.nix:2:20:
```
  |
2 | , django-mailman3, mailmanclient, readme_renderer
  |                    ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
