From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntfy-webpush: init at 0.1.3
Date: Mon, 02 Aug 2021 10:47:07 +0000
Message-ID: <132404.c890925368@nixpkgs.nixlore.dev>
In-Reply-To: <132404@nixpkgs.nixlore.dev>
References: <132404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132404#issuecomment-890925368
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132404` at 4e4abba7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ntfy
- python38Packages.ntfy-webpush (python39Packages.ntfy-webpush)

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/misc/ntfy-webpush/default.nix:29:0:
```
   |
29 |     description = "cloudbell webpush notification support for ntfy";
   | ^
```
--------

Result of `nixpkgs-review pr 132404` at 452584f9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ntfy
- python38Packages.ntfy-webpush (python39Packages.ntfy-webpush)

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/tools/misc/ntfy-webpush/default.nix:29:0:
```
   |
29 |     description = "cloudbell webpush notification support for ntfy";
   | ^
```
