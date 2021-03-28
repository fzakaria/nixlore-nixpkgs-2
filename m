From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch: init at 1.3.6
Date: Sun, 28 Mar 2021 17:17:38 +0000
Message-ID: <117893.c808927179@nixpkgs.nixlore.dev>
In-Reply-To: <117893@nixpkgs.nixlore.dev>
References: <117893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117893#issuecomment-808927179
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117893` at c8ca1fd0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- opensnitchd <https://gist.github.com/a2db8e4c77150715a53fd72403ed3bb9>

  1 package built successfully:

- opensnitch-ui

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/networking/opensnitch/ui.nix:42:0:
```
   |
42 |     description = "An application firewall";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117893` at c8ca1fd0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- opensnitchd <https://gist.github.com/2794418046b8015f82ab0e9eaa233bbd>

  1 package built successfully:

- opensnitch-ui

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/networking/opensnitch/ui.nix:42:0:
```
   |
42 |     description = "An application firewall";
   | ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
