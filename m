From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pwntools: add bash completions
Date: Thu, 06 May 2021 12:27:13 +0000
Message-ID: <121907.c833482103@nixpkgs.nixlore.dev>
In-Reply-To: <121907@nixpkgs.nixlore.dev>
References: <121907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121907#issuecomment-833482103
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121907` at d1d671c0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- pwntools (python38Packages.pwntools)
- python39Packages.pwntools

  4 suggestions:

- warning: unused-argument

Unused argument: `makeWrapper`.
Near pkgs/development/python-modules/pwntools/default.nix:7:3:
```
  |
7 | , makeWrapper
  |   ^
```
- warning: unused-argument

Unused argument: `isPy3k`.
Near pkgs/development/python-modules/pwntools/default.nix:5:3:
```
  |
5 | , isPy3k
  |   ^
```
- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pwntools/default.nix:79:0:
```
   |
79 |     description = "CTF framework and exploit development library";
   | ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/pwntools/default.nix:23:3:
```
   |
23 | , fetchpatch
   |   ^
```
