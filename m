From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] treewide (darwin): fix or enable darwin build for many packages (2)
Date: Thu, 04 Mar 2021 08:35:57 +0000
Message-ID: <115051.c790430295@nixpkgs.nixlore.dev>
In-Reply-To: <115051@nixpkgs.nixlore.dev>
References: <115051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115051#issuecomment-790430295
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115051` at 87a0168f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- cconv <https://gist.github.com/6d79a3651c98995f5196f0a51a1bd8c9>
- clips <https://gist.github.com/225eb37408ab09481e4db1a18a3473ca>
- dadadodo <https://gist.github.com/c5f8e6ee34fd56379b2f946d997ca0cc>
- dos2unix <https://gist.github.com/56e42b0129cf12916a333c81162d6e2c>
- vimv <https://gist.github.com/ee160189a662c343637f5473b01e44bb>

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/tools/text/dadadodo/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/text/dadadodo/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 115051` at 87a0168f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- cconv <https://gist.github.com/cc2faf4649afa64f2bd209c51a4a57e4>
- clips <https://gist.github.com/8c082cdafc9911be2bd3c49f6128c336>
- dadadodo <https://gist.github.com/90a191aa5f6928fd9a6aa30a2d8f81a6>
- vimv <https://gist.github.com/e62d636191e6b2e37674f979837c8d26>

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/tools/text/dadadodo/default.nix:21:3:
```
   |
21 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/text/dadadodo/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
