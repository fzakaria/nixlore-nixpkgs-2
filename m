From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.praw: 7.1.4 -> 7.2.0
Date: Fri, 26 Feb 2021 08:40:37 +0000
Message-ID: <114445.c786498220@nixpkgs.nixlore.dev>
In-Reply-To: <114445@nixpkgs.nixlore.dev>
References: <114445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114445#issuecomment-786498220
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114445` at 287ef70b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.sopel

  8 packages built:

- python37Packages.praw <https://gist.github.com/397fccdcaf6013871110f44c4bd0fda1>
- python37Packages.prawcore <https://gist.github.com/22cf735988e5b2b2a8e864d90f51a035>
- python37Packages.sopel <https://gist.github.com/dc179995e09b1fe7e1f2346bee61148a>
- python38Packages.praw <https://gist.github.com/4cc9e552b6610ad38b784ae002493ba1>
- python38Packages.prawcore <https://gist.github.com/ca4a9811bb10030db6216fc313ebc029>
- python38Packages.sopel <https://gist.github.com/cb83d9b84e3480e8d0ca7b5a16cea0c9>
- python39Packages.praw <https://gist.github.com/d49bff4e6cb1a0d82a75ef2246a156b6>
- python39Packages.prawcore <https://gist.github.com/67c99f482cad7befa57d658811411bef>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/prawcore/default.nix:40:5:
```
   |
40 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/prawcore/default.nix:31:3:
```
   |
31 |   checkPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/prawcore/default.nix:38:5:
```
   |
38 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 114445` at 287ef70b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.sopel

  8 packages built:

- python37Packages.praw <https://gist.github.com/83966a7f0d3bce60d9e474d236dc4f45>
- python37Packages.prawcore <https://gist.github.com/8b65d28c34ab5ae85feecac98830a965>
- python37Packages.sopel <https://gist.github.com/fad33ca637c52ee3d9cedf97a67c1525>
- python38Packages.praw <https://gist.github.com/a434d56dafd15d237aab59110ee5f418>
- python38Packages.prawcore <https://gist.github.com/cd741823866cde73c7f4cabbdb15a431>
- python38Packages.sopel <https://gist.github.com/69beb62b2b59ff8e1a380a033e454ff2>
- python39Packages.praw <https://gist.github.com/120f73312a2b09b6505e1c09a88ab11c>
- python39Packages.prawcore <https://gist.github.com/4f52ea4dcb78859369a93fd4fa1eb714>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/prawcore/default.nix:40:5:
```
   |
40 |     maintainers = with maintainers; [ ];
   |     ^
```
- warning: python-explicit-check-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-explicit-check-phase.md>

Consider using `pytestCheckHook` in `checkInputs` rather than `checkPhase = "pytest";`.

Near pkgs/development/python-modules/prawcore/default.nix:31:3:
```
   |
31 |   checkPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/prawcore/default.nix:38:5:
```
   |
38 |     license = licenses.gpl3;
   |     ^
```
