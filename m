From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python38Packages.pika: add missing test input gevent
Date: Sat, 08 May 2021 09:47:38 +0000
Message-ID: <122170.c835252833@nixpkgs.nixlore.dev>
In-Reply-To: <122170@nixpkgs.nixlore.dev>
References: <122170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122170#issuecomment-835252833
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122170` at b5736925 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.pika
- python38Packages.pika-pool
- python39Packages.pika
- python39Packages.pika-pool

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pika/default.nix:23:0:
```
   |
23 |     description = "Pure-Python implementation of the AMQP 0-9-1 protocol";
   | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pika/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 122170` at b5736925 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.pika
- python38Packages.pika-pool
- python39Packages.pika
- python39Packages.pika-pool

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pika/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/development/python-modules/pika/default.nix:23:0:
```
   |
23 |     description = "Pure-Python implementation of the AMQP 0-9-1 protocol";
   | ^
```
