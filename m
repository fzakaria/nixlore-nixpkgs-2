From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: 1.4.2 -> 1.4.4
Date: Sat, 27 Feb 2021 06:20:49 +0000
Message-ID: <114534.c787014004@nixpkgs.nixlore.dev>
In-Reply-To: <114534@nixpkgs.nixlore.dev>
References: <114534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114534#issuecomment-787014004
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114534` at c80d8c6f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built:

- mosdepth <https://gist.github.com/3bbf77c97a93f584c5e055dc342f9d02>
- nim <https://gist.github.com/ba99e892b5463163461c3db6dd447d64>
- nim-unwrapped <https://gist.github.com/a2d9538244d29fe3d736c13c60d37771>
- nimble-unwrapped <https://gist.github.com/b14304fff66446af060fc4bd816e7ae9>
- nimlsp <https://gist.github.com/fdc15cb2b62f8ec53545076e41d9f17b>
- nimmm <https://gist.github.com/5366e60d0677d4bf8678ddc3176443f8>
- nrpl <https://gist.github.com/50fde20c1168a18917e6df863078fc41>
- vimPlugins.fruzzy <https://gist.github.com/6a1b8264099f28764c24f948c9fd8659>

  4 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/development/compilers/nim/default.nix:169:7:
```
    |
169 |       buildInputs = [ openssl ];
    |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/nim/default.nix:169:7:
```
    |
169 |       buildInputs = [ openssl ];
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/compilers/nim/default.nix:115:9:
```
    |
115 |         ./NIM_CONFIG_DIR.patch
    |         ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/nim/default.nix:179:7:
```
    |
179 |       installPhase = ''
    |       ^
```
--------

Result of `nixpkgs-review pr 114534` at c80d8c6f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- nrpl

  4 packages built:

- mosdepth <https://gist.github.com/0f2aa6ad83b5be3ed4e18282295df244>
- nim <https://gist.github.com/f7425297efc0284f05c6f7ea753b78aa>
- nimlsp <https://gist.github.com/e6bc63ff016746812cadc3250760b9e0>
- nimmm <https://gist.github.com/72c333db755f3210021e64eee15e496a>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/compilers/nim/default.nix:115:9:
```
    |
115 |         ./NIM_CONFIG_DIR.patch
    |         ^
```
