From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmic: 2.9.5 -> 2.9.6
Date: Fri, 12 Feb 2021 10:44:46 +0000
Message-ID: <112878.c778120206@nixpkgs.nixlore.dev>
In-Reply-To: <112878@nixpkgs.nixlore.dev>
References: <112878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112878#issuecomment-778120206
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112878` at 0a3e7448 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gmic <https://gist.github.com/f46df2f9d506fe3fc49cc67bfe2b6df1>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/graphics/gmic/default.nix:50:3:
```
   |
50 |   meta = with lib; {
   |   ^
```
