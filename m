From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrus: 450 -> 451
Date: Thu, 19 Aug 2021 17:38:29 +0000
Message-ID: <134737.c902111452@nixpkgs.nixlore.dev>
In-Reply-To: <134737@nixpkgs.nixlore.dev>
References: <134737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134737#issuecomment-902111452
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134737` at 87098c66 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hydrus

  1 suggestion:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-nose-1.3.7

Near pkgs/applications/graphics/hydrus/default.nix:53:3:
```
   |
53 |   checkInputs = with python3Packages; [ nose mock httmock ];
   |   ^
```
Near pkgs/applications/graphics/hydrus/default.nix:27:3:
```
   |
27 |   propagatedBuildInputs = with python3Packages; [
   |   ^
```
--------

Result of `nixpkgs-review pr 134737` at 87098c66 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- hydrus

  1 suggestion:

- warning: duplicate-check-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/duplicate-check-inputs.md>

Dependencies listed in `propagatedBuildInputs` should not be repeated in `checkInputs`.

Detected duplicates:

- python3.9-nose-1.3.7

Near pkgs/applications/graphics/hydrus/default.nix:53:3:
```
   |
53 |   checkInputs = with python3Packages; [ nose mock httmock ];
   |   ^
```
Near pkgs/applications/graphics/hydrus/default.nix:27:3:
```
   |
27 |   propagatedBuildInputs = with python3Packages; [
   |   ^
```
