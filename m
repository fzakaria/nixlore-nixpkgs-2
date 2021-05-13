From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: Patch check for `gdb-multiarch`
Date: Thu, 13 May 2021 19:13:59 +0000
Message-ID: <122873.c840774176@nixpkgs.nixlore.dev>
In-Reply-To: <122873@nixpkgs.nixlore.dev>
References: <122873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122873#issuecomment-840774176
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122873` at 1176e0c9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- pwntools (python38Packages.pwntools)
- python39Packages.pwntools

  1 suggestion:

- warning: python-include-tests <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md>

Consider adding a `checkPhase` for tests, or if not feasible, `pythonImportsCheck`.

Near pkgs/development/python-modules/pwntools/default.nix:83:0:
```
   |
83 |     description = "CTF framework and exploit development library";
   | ^
```
