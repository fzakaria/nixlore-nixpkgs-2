From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmctrl: support cross-compilation
Date: Wed, 14 Jul 2021 22:08:47 +0000
Message-ID: <130231.c880242255@nixpkgs.nixlore.dev>
In-Reply-To: <130231@nixpkgs.nixlore.dev>
References: <130231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130231#issuecomment-880242255
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130231` at 65394f22 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- plover.stable

  6 packages built successfully:

- jumpapp
- libinput-gestures
- rxvt-unicode
- surf-display
- ulauncher
- wmctrl

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/tools/X11/wmctrl/default.nix:25:15:
```
   |
25 |   patches = [ ./64-bit-data.patch ];
   |               ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/X11/wmctrl/default.nix:30:5:
```
   |
30 |     license = lib.licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 130231` at 65394f22 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- plover.stable

  4 packages built successfully:

- libinput-gestures
- surf-display
- ulauncher
- wmctrl
