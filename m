From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hunspell-dicts: add Dutch dictionary
Date: Fri, 04 Jun 2021 20:55:06 +0000
Message-ID: <125729.c854992876@nixpkgs.nixlore.dev>
In-Reply-To: <125729@nixpkgs.nixlore.dev>
References: <125729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125729#issuecomment-854992876
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125729` at 496e8d42 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- rstudio
- rstudioWrapper

  1 package built successfully:

- hunspellDicts.nl_NL (hunspellDicts.nl_nl)

  3 suggestions:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/libraries/hunspell/dictionaries.nix:792:5:
```
    |
792 |     name = "hunspell-dict-nl-nl-${version}";
    |     ^
```
Near pkgs/development/libraries/hunspell/dictionaries.nix:793:5:
```
    |
793 |     version = "2.20.19";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/hunspell/dictionaries.nix:809:7:
```
    |
809 |       maintainers = with maintainers; [ ];
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall`.

Near pkgs/development/libraries/hunspell/dictionaries.nix:11:5:
```
   |
11 |     installPhase = ''
   |     ^
```
--------

Result of `nixpkgs-review pr 125729` at 496e8d42 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- rstudio

  1 package built successfully:

- hunspellDicts.nl_NL (hunspellDicts.nl_nl)

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/hunspell/dictionaries.nix:809:7:
```
    |
809 |       maintainers = with maintainers; [ ];
    |       ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall`.

Near pkgs/development/libraries/hunspell/dictionaries.nix:11:5:
```
   |
11 |     installPhase = ''
   |     ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/libraries/hunspell/dictionaries.nix:792:5:
```
    |
792 |     name = "hunspell-dict-nl-nl-${version}";
    |     ^
```
Near pkgs/development/libraries/hunspell/dictionaries.nix:793:5:
```
    |
793 |     version = "2.20.19";
    |     ^
```
