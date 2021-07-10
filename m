From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ratelim: init at 0.1.6
Date: Sat, 10 Jul 2021 12:00:30 +0000
Message-ID: <129843.c877626638@nixpkgs.nixlore.dev>
In-Reply-To: <129843@nixpkgs.nixlore.dev>
References: <129843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129843#issuecomment-877626638
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129843` at b9931849 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.ratelim
- python39Packages.ratelim

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/ratelim/default.nix:26:0:
```
   |
26 |     description = "Simple Python library that limits the number of times a function can be called during a time interval";
   | ^
```
--------

Result of `nixpkgs-review pr 129843` at 1dbc93ad run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.ratelim
- python39Packages.ratelim
