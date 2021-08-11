From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] translatepy: init at 2.0
Date: Wed, 11 Aug 2021 12:10:20 +0000
Message-ID: <133457.c896772207@nixpkgs.nixlore.dev>
In-Reply-To: <133457@nixpkgs.nixlore.dev>
References: <133457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133457#issuecomment-896772207
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133457` at 0de7d6d1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.pyuseragents
- python38Packages.translatepy
- python39Packages.pyuseragents
- translatepy (python39Packages.translatepy)

  2 suggestions:

- warning: python-imports-check-typo <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-imports-check-typo.md>

A likely typo in the `pythonImportsTest` argument was found. Did you mean `pythonImportsCheck`?

Near pkgs/development/python-modules/pyuseragents/default.nix:20:3:
```
   |
20 |   pythonImportsTest = [ "pyuseragents" ];
   |   ^
```
- warning: python-imports-check-typo <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-imports-check-typo.md>

A likely typo in the `pythonImportsTest` argument was found. Did you mean `pythonImportsCheck`?

Near pkgs/development/python-modules/translatepy/default.nix:34:3:
```
   |
34 |   pythonImportsTest = [ "translatepy" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 133457` at 632730c7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.pyuseragents
- python38Packages.translatepy
- python39Packages.pyuseragents
- translatepy (python39Packages.translatepy)
