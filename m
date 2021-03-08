From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.alkimia: 8.0.4 -> 8.1.0
Date: Mon, 08 Mar 2021 04:41:39 +0000
Message-ID: <115377.c792457331@nixpkgs.nixlore.dev>
In-Reply-To: <115377@nixpkgs.nixlore.dev>
References: <115377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115377#issuecomment-792457331
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115377` at d790e59e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- libsForQt512.alkimia

  3 packages built:

- kmymoney <https://gist.github.com/859d0f790e88f323d2d7c896e2cb0314>
- libsForQt5.alkimia <https://gist.github.com/3360f0333076d2974f986a537d5ee323> (libsForQt515.alkimia ,plasma5Packages.alkimia)
- libsForQt514.alkimia <https://gist.github.com/e326d3181e80804e205df294cc352f66>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/alkimia/default.nix:20:3:
```
   |
20 |   meta = {
   |   ^
```
