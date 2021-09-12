From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] X11 fractional scaling patch for gnome-control-center and mutter #137549
Date: Sun, 12 Sep 2021 23:45:05 +0000
Message-ID: <137556.c917734706@nixpkgs.nixlore.dev>
In-Reply-To: <137556@nixpkgs.nixlore.dev>
References: <137556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137556#issuecomment-917734706
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137556` at 83cc08e4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages skipped due to time constraints:

- adapta-gtk-theme
- chrome-gnome-shell
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- ...

  3 packages built successfully:

- gnome.gpaste
- gnome.mutter
- phoc

--------

Result of `nixpkgs-review pr 137556` at 83cc08e4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages built successfully:

- adapta-gtk-theme
- chrome-gnome-shell
- gnome.gnome-control-center (gnome.gnome_control_center)
- gnome.gnome-session (gnome.gnome_session)
- gnome.gnome-shell (gnome.gnome_shell)
- gnome.gnome-terminal (gnome.gnome_terminal)
- gnome.gnome-tweaks (gnome.gnome-tweak-tool)
- gnome.gpaste
- gnome.mutter
- gnome.pomodoro
- gnomeExtensions.easyScreenCast
- gnomeExtensions.gsconnect
- gnomeExtensions.night-theme-switcher
- gnomeExtensions.system-monitor
- pantheon.elementary-session-settings
- phoc
- phosh
- vimix-gtk-themes
- whitesur-gtk-theme

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/desktops/gnome/core/gnome-control-center/default.nix:81:5:
```
   |
81 |     (substituteAll {
   |     ^
```
