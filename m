From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxappearance: add wrapGAppsHook
Date: Sun, 18 Jul 2021 07:38:43 +0000
Message-ID: <130518.c882014280@nixpkgs.nixlore.dev>
In-Reply-To: <130518@nixpkgs.nixlore.dev>
References: <130518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130518#issuecomment-882014280
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130518` at d015fb1e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- lxappearance
- lxappearance-gtk2

--------

Result of `nixpkgs-review pr 130518` at d015fb1e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- lxappearance
- lxappearance-gtk2

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/desktops/lxde/core/lxappearance/default.nix:33:5:
```
   |
33 |     ./lxappearance-0.6.3-xdg.system.data.dirs.patch
   |     ^
```
