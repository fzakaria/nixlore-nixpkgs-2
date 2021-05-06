From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.graphite-web: fix build
Date: Thu, 06 May 2021 14:06:00 +0000
Message-ID: <121921.c833551340@nixpkgs.nixlore.dev>
In-Reply-To: <121921@nixpkgs.nixlore.dev>
References: <121921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121921#issuecomment-833551340
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121921` at 1c95d631 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.graphite-web
- python39Packages.graphite-web

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/graphite-web/default.nix:65:0:
```
   |
65 |     description = "Enterprise scalable realtime graphing";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/graphite-web/default.nix:28:5:
```
   |
28 |     ./update-django-tagging.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 121921` at 1c95d631 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.graphite-web
- python39Packages.graphite-web

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/graphite-web/default.nix:65:0:
```
   |
65 |     description = "Enterprise scalable realtime graphing";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/graphite-web/default.nix:28:5:
```
   |
28 |     ./update-django-tagging.patch
   |     ^
```
