From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-compose: 0.1.5 -> 0.2.0pre-2021-05-18
Date: Tue, 18 May 2021 23:02:15 +0000
Message-ID: <123591.c843622519@nixpkgs.nixlore.dev>
In-Reply-To: <123591@nixpkgs.nixlore.dev>
References: <123591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123591#issuecomment-843622519
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123591` at 81c7dd1d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- podman-compose

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/virtualization/podman-compose/default.nix:22:0:
```
   |
22 |     description = "An implementation of docker-compose with podman backend";
   | ^
```
--------

Result of `nixpkgs-review pr 123591` at 81c7dd1d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- podman-compose
- tests.trivial

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/virtualization/podman-compose/default.nix:22:0:
```
   |
22 |     description = "An implementation of docker-compose with podman backend";
   | ^
```
