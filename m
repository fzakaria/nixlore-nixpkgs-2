From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrus: 457 -> 458
Date: Wed, 13 Oct 2021 21:22:53 +0000
Message-ID: <141566.c942731615@nixpkgs.nixlore.dev>
In-Reply-To: <141566@nixpkgs.nixlore.dev>
References: <141566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141566#issuecomment-942731615
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141566` at 8827abe7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 141566` at 8827abe7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
