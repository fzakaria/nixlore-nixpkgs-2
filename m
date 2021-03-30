From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moodle-dl: init at 2.1.2.5
Date: Tue, 30 Mar 2021 18:33:40 +0000
Message-ID: <118087.c810485449@nixpkgs.nixlore.dev>
In-Reply-To: <118087@nixpkgs.nixlore.dev>
References: <118087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118087#issuecomment-810485449
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118087` at eed576d3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- moodle-dl

  3 suggestions:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/networking/moodle-dl/default.nix:27:0:
```
   |
27 |     description = "A Moodle downloader that downloads course content fast from Moodle";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/tools/networking/moodle-dl/default.nix:11:15:
```
   |
11 |   patches = [ ./readchar-version.patch ]; # nixpkgs doesn't have version 2.0.1, so we use 2.0.0
   |               ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/networking/moodle-dl/default.nix:1:3:
```
  |
1 | { stdenv, lib, python3Packages }:
  |   ^
```
--------

Result of `nixpkgs-review pr 118087` at 03450b9e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- moodle-dl

  1 suggestion:

- warning: no-python-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md>

Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
Near pkgs/tools/networking/moodle-dl/default.nix:30:0:
```
   |
30 |     description = "A Moodle downloader that downloads course content fast from Moodle";
   | ^
```
