From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.gruntfuggly.todo-tree: 0.0.205 -> 0.0.206
Date: Fri, 19 Mar 2021 17:11:19 +0000
Message-ID: <116943.c802984229@nixpkgs.nixlore.dev>
In-Reply-To: <116943@nixpkgs.nixlore.dev>
References: <116943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116943#issuecomment-802984229
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116943` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- vscode-extensions.gruntfuggly.todo-tree

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

vscode-extensions.gruntfuggly.todo-tree:

warning: maintainers-missing
Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vscode-extensions/default.nix:383:9:
```
    |
383 |         meta = with lib; {
    |         ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
warning: build-tools-in-build-inputs
unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/misc/vscode-extensions/vscode-utils.nix:25:5:
```
   |
25 |     buildInputs = [ unzip ] ++ buildInputs;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
warning: unused-argument
Unused argument: `src`.
Near pkgs/misc/vscode-extensions/vscode-utils.nix:5:5:
```
  |
5 |     src,
  |     ^
```
