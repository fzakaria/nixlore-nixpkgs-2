From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.thunar: 4.16.6 -> 4.16.8
Date: Sun, 09 May 2021 02:03:35 +0000
Message-ID: <122283.c835627746@nixpkgs.nixlore.dev>
In-Reply-To: <122283@nixpkgs.nixlore.dev>
References: <122283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122283#issuecomment-835627746
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122283` at 8f4ba475 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- xfce.thunar (xfce.thunar-bare ,xfce.thunar-build ,xfce.thunarx-2-dev)
- xfce.thunar-archive-plugin
- xfce.thunar-dropbox-plugin
- xfce.xfdesktop

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:366:7:
```
    |
366 |       value = f name (catAttrs name sets);
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/desktops/xfce/core/thunar/default.nix:46:5:
```
   |
46 |     ./thunarx_plugins_directory.patch
   |     ^
```
--------

Result of `nixpkgs-review pr 122283` at 8f4ba475 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- xfce.thunar (xfce.thunar-bare ,xfce.thunar-build ,xfce.thunarx-2-dev)
- xfce.thunar-archive-plugin
- xfce.thunar-dropbox-plugin
- xfce.xfdesktop
