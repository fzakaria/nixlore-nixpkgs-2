From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim: 1.4.6 -> 1.4.8
Date: Tue, 15 Jun 2021 10:21:21 +0000
Message-ID: <126920.c861379618@nixpkgs.nixlore.dev>
In-Reply-To: <126920@nixpkgs.nixlore.dev>
References: <126920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126920#issuecomment-861379618
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126920` at 84a4536e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- nrpl

  5 packages built successfully:

- mosdepth
- nim
- nimlsp
- nimmm
- swaycwd

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/nim/default.nix:198:7:
```
    |
198 |       ./nim.cfg.patch
    |       ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/compilers/nim/default.nix:190:5:
```
    |
190 |     name = "${targetPlatform.config}-nim-wrapper-${nim'.version}";
    |     ^
```
Near pkgs/development/compilers/nim/default.nix:191:19:
```
    |
191 |     inherit (nim') version;
    |                   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/nim/default.nix:109:7:
```
    |
109 |       ./NIM_CONFIG_DIR.patch
    |       ^
```
--------

Result of `nixpkgs-review pr 126920` at 84a4536e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built successfully:

- hottext
- mosdepth
- nim
- nim-unwrapped
- nimble-unwrapped
- nimlsp
- nimmm
- nrpl
- swaycwd
- vimPlugins.fruzzy

  6 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/nim/default.nix:198:7:
```
    |
198 |       ./nim.cfg.patch
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/nim/default.nix:178:5:
```
    |
178 |     installPhase = ''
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
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/compilers/nim/default.nix:168:5:
```
    |
168 |     buildInputs = [ openssl ];
    |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/compilers/nim/default.nix:190:5:
```
    |
190 |     name = "${targetPlatform.config}-nim-wrapper-${nim'.version}";
    |     ^
```
Near pkgs/development/compilers/nim/default.nix:191:19:
```
    |
191 |     inherit (nim') version;
    |                   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/compilers/nim/default.nix:109:7:
```
    |
109 |       ./NIM_CONFIG_DIR.patch
    |       ^
```
