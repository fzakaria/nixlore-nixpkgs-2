From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.gruntfuggly.todo-tree: 0.0.198 -> 0.0.201
Date: Mon, 08 Mar 2021 18:54:21 +0000
Message-ID: <115438.c792990841@nixpkgs.nixlore.dev>
In-Reply-To: <115438@nixpkgs.nixlore.dev>
References: <115438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115438#issuecomment-792990841
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115438` at c666f8df run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- vscode-extensions.gruntfuggly.todo-tree <https://gist.github.com/efb464078aa3d87ada8b74b8050875c8>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vscode-extensions/default.nix:371:9:
```
    |
371 |         meta = with lib; {
    |         ^
```
