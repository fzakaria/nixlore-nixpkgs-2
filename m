From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] privacyIDEA: 3.3 -> 3.5.1
Date: Fri, 19 Mar 2021 21:41:11 +0000
Message-ID: <116969.c803149814@nixpkgs.nixlore.dev>
In-Reply-To: <116969@nixpkgs.nixlore.dev>
References: <116969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116969#issuecomment-803149814
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116969` at 61cd8427 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.privacyidea <https://gist.github.com/fcbd26617b5e9331d4b87c63de6594a7>
- python38Packages.pydash <https://gist.github.com/462ae6eab5ebe4a2e76c4af915f64250>
- python39Packages.privacyidea <https://gist.github.com/4c0b73a9fa4ea4be3d8d899e765898d3>
- python39Packages.pydash <https://gist.github.com/5049cfbb86b8083d108448d1d9a8c454>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pydash/default.nix:14:15:
```
   |
14 |   patches = [ ./0001-Only-build-unit-tests.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 116969` at d0a55e85 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.privacyidea <https://gist.github.com/9abfdebb7bfb8d8b54a7f25204a7d0c4>
- python38Packages.pydash <https://gist.github.com/be6464b21016d07b6b284b997489ad1e>
- python39Packages.privacyidea <https://gist.github.com/74ab691d4554f1df320472fb5e843405>
- python39Packages.pydash <https://gist.github.com/2c3b232ca2a53783732be7f549579bed>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/pydash/default.nix:14:15:
```
   |
14 |   patches = [ ./0001-Only-build-unit-tests.patch ];
   |               ^
```
