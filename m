From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfce: does not explicitly require a gvfs package
Date: Wed, 28 Apr 2021 16:09:03 +0000
Message-ID: <121046.c828581252@nixpkgs.nixlore.dev>
In-Reply-To: <121046@nixpkgs.nixlore.dev>
References: <121046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121046#issuecomment-828581252
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121046` at 54247e98 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- xfce.gigolo
- xfce.thunar (xfce.thunar-bare ,xfce.thunar-build ,xfce.thunarx-2-dev)
- xfce.thunar-archive-plugin
- xfce.thunar-dropbox-plugin
- xfce.xfdesktop

--------

Result of `nixpkgs-review pr 121046` at 54247e98 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- xfce.gigolo
- xfce.thunar (xfce.thunar-bare ,xfce.thunar-build ,xfce.thunarx-2-dev)
- xfce.thunar-archive-plugin
- xfce.thunar-dropbox-plugin
- xfce.xfdesktop

  3 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'exo-csource' doesn't match anything in file 'src/Makefile.am'
Near pkgs/desktops/xfce/applications/gigolo/default.nix:5:0:
```
  |
5 |   pname = "gigolo";
  | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near lib/attrsets.nix:362:7:
```
    |
362 |       value = f name (catAttrs name sets);
    |       ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/xfce/core/thunar/default.nix:46:5:
```
   |
46 |     ./thunarx_plugins_directory.patch
   |     ^
```
