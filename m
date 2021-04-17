From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome3.{gnome-shell,metacity,gnome-flashback}: fix build
Date: Sat, 17 Apr 2021 07:32:09 +0000
Message-ID: <119690.c821782290@nixpkgs.nixlore.dev>
In-Reply-To: <119690@nixpkgs.nixlore.dev>
References: <119690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119690#issuecomment-821782290
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119690` at 3fc7b85d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages built successfully:

- adapta-gtk-theme
- chrome-gnome-shell
- gnome3.gnome-flashback
- gnome3.gnome-session (gnome3.gnome_session)
- gnome3.gnome-shell (gnome3.gnome_shell)
- gnome3.gnome-terminal (gnome3.gnome_terminal)
- gnome3.gnome-tweaks (gnome3.gnome-tweak-tool)
- gnome3.metacity
- gnome3.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- pantheon.elementary-session-settings

  3 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/gnome-3/misc/metacity/default.nix:29:5:
```
   |
29 |     (substituteAll {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/misc/metacity/default.nix:70:5:
```
   |
70 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix:197:7:
```
    |
197 |       license = licenses.gpl2;
    |       ^
```
