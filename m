From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] GNOME 40 fixups
Date: Thu, 25 Mar 2021 00:02:54 +0000
Message-ID: <117535.c806260650@nixpkgs.nixlore.dev>
In-Reply-To: <117535@nixpkgs.nixlore.dev>
References: <117535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117535#issuecomment-806260650
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117535` at a275df65 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages skipped due to time constraints:

- gnome3.gnome-calendar
- gnome3.gnome-session (gnome3.gnome_session)
- pantheon.elementary-session-settings

  2 packages built successfully:

- cantarell-fonts
- orca (gnome3.orca)

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/fonts/cantarell-fonts/default.nix:34:5:
```
   |
34 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 117535` at a275df65 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- cantarell-fonts
- gnome3.gnome-calendar
- gnome3.gnome-session (gnome3.gnome_session)
- orca (gnome3.orca)
- pantheon.elementary-session-settings

  5 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/data/fonts/cantarell-fonts/default.nix:34:5:
```
   |
34 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/gnome-3/core/gnome-session/default.nix:18:5:
```
   |
18 |     (substituteAll {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/apps/gnome-calendar/default.nix:82:5:
```
   |
82 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/desktops/gnome-3/apps/gnome-calendar/default.nix:3:3:
```
  |
3 | , fetchpatch
  |   ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/desktops/gnome-3/core/gnome-session/default.nix:4:3:
```
  |
4 | , fetchpatch }:
  |   ^
```
