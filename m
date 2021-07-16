From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygame-gui: init at 0.5.7
Date: Fri, 16 Jul 2021 00:30:12 +0000
Message-ID: <130328.c881092882@nixpkgs.nixlore.dev>
In-Reply-To: <130328@nixpkgs.nixlore.dev>
References: <130328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130328#issuecomment-881092882
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130328` at 62335614 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pygame-gui
- python39Packages.pygame-gui

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pygame-gui/default.nix:24:5:
```
   |
24 |     (substituteAll {
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/pygame-gui/default.nix:28:5:
```
   |
28 |     ./skip-clipboard-tests.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 130328` at 41274604 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pygame-gui
- python39Packages.pygame-gui
