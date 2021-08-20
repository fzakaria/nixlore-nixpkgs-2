From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_scala=5F2=5F12:_2.12.13_=E2=86=92_2.12.14?=
Date: Fri, 20 Aug 2021 15:57:46 +0000
Message-ID: <134867.c902792987@nixpkgs.nixlore.dev>
In-Reply-To: <134867@nixpkgs.nixlore.dev>
References: <134867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134867#issuecomment-902792987
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134867` at cd95007a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- scala_2_12

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/compilers/scala/2.x.nix:40:3:
```
   |
40 |   name = "scala-${version}";
   |   ^
```
Near pkgs/development/compilers/scala/2.x.nix:38:10:
```
   |
38 |   inherit version;
   |          ^
```
--------

Result of `nixpkgs-review pr 134867` at cd95007a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- scala_2_12

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/compilers/scala/2.x.nix:40:3:
```
   |
40 |   name = "scala-${version}";
   |   ^
```
Near pkgs/development/compilers/scala/2.x.nix:38:10:
```
   |
38 |   inherit version;
   |          ^
```
