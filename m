From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ispell: 3.4.00 -> 3.4.04
Date: Sat, 07 Aug 2021 02:21:32 +0000
Message-ID: <132958.c894591988@nixpkgs.nixlore.dev>
In-Reply-To: <132958@nixpkgs.nixlore.dev>
References: <132958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132958#issuecomment-894591988
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132958` at 7444a4b9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- rstudio

  4 packages built successfully:

- hunspellDicts.de-at (hunspellDicts.de_AT)
- hunspellDicts.de-ch (hunspellDicts.de_CH)
- hunspellDicts.de-de (hunspellDicts.de_DE)
- ispell

--------

Result of `nixpkgs-review pr 132958` at 7444a4b9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- rstudio
- rstudioWrapper

  5 packages built successfully:

- hunspellDicts.de-at (hunspellDicts.de_AT)
- hunspellDicts.de-ch (hunspellDicts.de_CH)
- hunspellDicts.de-de (hunspellDicts.de_DE)
- ibus-engines.typing-booster
- ispell

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/text/ispell/default.nix:32:3:
```
   |
32 |   meta = with lib; {
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

bison is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/tools/text/ispell/default.nix:12:3:
```
   |
12 |   buildInputs = [ bison ncurses ];
   |   ^
```
