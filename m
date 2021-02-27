From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.gruntfuggly.todo-tree: 0.0.196 -> 0.0.198
Date: Sat, 27 Feb 2021 23:19:36 +0000
Message-ID: <114603.c787202781@nixpkgs.nixlore.dev>
In-Reply-To: <114603@nixpkgs.nixlore.dev>
References: <114603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114603#issuecomment-787202781
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114603` at f6982a7b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- vscode-extensions.gruntfuggly.todo-tree <https://gist.github.com/fbd3193efd656cb53073e32e42f893cb>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vscode-extensions/default.nix:371:9:
```
    |
371 |         meta = with lib; {
    |         ^
```
