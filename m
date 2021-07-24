From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: Fix build on Darwin
Date: Sat, 24 Jul 2021 17:22:17 +0000
Message-ID: <131324.c886083307@nixpkgs.nixlore.dev>
In-Reply-To: <131324@nixpkgs.nixlore.dev>
References: <131324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131324#issuecomment-886083307
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131324` at 1fa46c67 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vscode-extensions.vadimcn.vscode-lldb

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/vscode-extensions/vscode-lldb/default.nix:54:15:
```
   |
54 |   patches = [ ./cmake-build-extension-only.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 131324` at 1fa46c67 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vscode-extensions.vadimcn.vscode-lldb

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/vscode-extensions/vscode-lldb/default.nix:54:15:
```
   |
54 |   patches = [ ./cmake-build-extension-only.patch ];
   |               ^
```
