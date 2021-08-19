From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pymol: 2.3.0 -> 2.5.0
Date: Thu, 19 Aug 2021 03:25:38 +0000
Message-ID: <134720.c901580199@nixpkgs.nixlore.dev>
In-Reply-To: <134720@nixpkgs.nixlore.dev>
References: <134720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134720#issuecomment-901580199
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134720` at 5a3329d7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pymol

  2 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/science/chemistry/pymol/default.nix:52:0:
```
   |
52 |     description = description;
   | ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/applications/science/chemistry/pymol/default.nix:1:8:
```
  |
1 | { lib, fetchurl, fetchFromGitHub, makeDesktopItem
  |        ^
```
--------

Result of `nixpkgs-review pr 134720` at 8992ae0c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pymol

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/applications/science/chemistry/pymol/default.nix:62:0:
```
   |
62 |     inherit description;
   | ^
```
