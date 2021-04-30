From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: 1.4.4 -> 1.4.6
Date: Fri, 30 Apr 2021 15:05:13 +0000
Message-ID: <121282.c830158178@nixpkgs.nixlore.dev>
In-Reply-To: <121282@nixpkgs.nixlore.dev>
References: <121282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121282#issuecomment-830158178
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121282` at 92d9d695 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- mosdepth
- nim
- nim-unwrapped
- nimble-unwrapped
- nimlsp
- nimmm
- nrpl
- swaycwd
- vimPlugins.fruzzy

  5 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/compilers/nim/default.nix:198:7:
```
    |
198 |       ./nim.cfg.patch
    |       ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/compilers/nim/default.nix:168:5:
```
    |
168 |     buildInputs = [ openssl ];
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/compilers/nim/default.nix:168:5:
```
    |
168 |     buildInputs = [ openssl ];
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/nim/default.nix:178:5:
```
    |
178 |     installPhase = ''
    |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/compilers/nim/default.nix:109:7:
```
    |
109 |       ./NIM_CONFIG_DIR.patch
    |       ^
```
--------

Result of `nixpkgs-review pr 121282` at 92d9d695 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- nrpl

  5 packages built successfully:

- mosdepth
- nim
- nimlsp
- nimmm
- swaycwd

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/compilers/nim/default.nix:109:7:
```
    |
109 |       ./NIM_CONFIG_DIR.patch
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/compilers/nim/default.nix:198:7:
```
    |
198 |       ./nim.cfg.patch
    |       ^
```
