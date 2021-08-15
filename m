From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xterm: 367 -> 368
Date: Sun, 15 Aug 2021 02:46:19 +0000
Message-ID: <133989.c898986725@nixpkgs.nixlore.dev>
In-Reply-To: <133989@nixpkgs.nixlore.dev>
References: <133989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133989#issuecomment-898986725
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133989` at 70cba623 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- crowbar
- herbstluftwm
- notion
- tigervnc
- xterm

--------

Result of `nixpkgs-review pr 133989` at 70cba623 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- crowbar
- herbstluftwm
- notion
- playonlinux
- tigervnc
- xterm

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/applications/terminal-emulators/xterm/default.nix:35:15:
```
   |
35 |   patches = [ ./sixel-256.support.patch ]
   |               ^
```
