From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests-http-signature: fix error in tests
Date: Wed, 28 Apr 2021 07:07:02 +0000
Message-ID: <120987.c828203900@nixpkgs.nixlore.dev>
In-Reply-To: <120987@nixpkgs.nixlore.dev>
References: <120987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120987#issuecomment-828203900
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120987` at 5ec538f1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.requests-http-signature
- python39Packages.requests-http-signature

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-cryptography-3.4.7

Near pkgs/development/python-modules/requests-http-signature/default.nix:25:3:
```
   |
25 |   checkInputs = [ cryptography ];
   |   ^
```
Near pkgs/development/python-modules/requests-http-signature/default.nix:22:3:
```
   |
22 |   propagatedBuildInputs = [ requests ]
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-cryptography-3.4.7

Near pkgs/development/python-modules/requests-http-signature/default.nix:25:3:
```
   |
25 |   checkInputs = [ cryptography ];
   |   ^
```
Near pkgs/development/python-modules/requests-http-signature/default.nix:22:3:
```
   |
22 |   propagatedBuildInputs = [ requests ]
   |   ^
```
--------

Result of `nixpkgs-review pr 120987` at 5ec538f1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.requests-http-signature
- python39Packages.requests-http-signature

  2 suggestions:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-cryptography-3.4.7

Near pkgs/development/python-modules/requests-http-signature/default.nix:25:3:
```
   |
25 |   checkInputs = [ cryptography ];
   |   ^
```
Near pkgs/development/python-modules/requests-http-signature/default.nix:22:3:
```
   |
22 |   propagatedBuildInputs = [ requests ]
   |   ^
```
- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.8-cryptography-3.4.7

Near pkgs/development/python-modules/requests-http-signature/default.nix:25:3:
```
   |
25 |   checkInputs = [ cryptography ];
   |   ^
```
Near pkgs/development/python-modules/requests-http-signature/default.nix:22:3:
```
   |
22 |   propagatedBuildInputs = [ requests ]
   |   ^
```
