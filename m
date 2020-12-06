From: "ishan9299" <ishan9299@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP] Wayfire package.
Date: Sun, 06 Dec 2020 15:12:49 +0000
Message-ID: <105970.c739516366@nixpkgs.nixlore.dev>
In-Reply-To: <105970@nixpkgs.nixlore.dev>
References: <105970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105970#issuecomment-739516366
X-GitHub-Login: ishan9299
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now the icons are missing in the menu and the wcm settings app.
```
(wcm:6724): Gtk-WARNING **: 19:37:24.796: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/check-symbolic.svg.
This may indicate that pixbuf loaders or the mime database could not be found.

(wcm:6724): Gtk-WARNING **: 19:37:24.817: Could not find the icon 'window-minimize-symbolic-ltr'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
	http://icon-theme.freedesktop.org/releases
```
Also the wayland-logout binary (submodule of wf-shell) complains about missing lsof command.
```
./result/bin/wayland-logout: line 24: lsof: command not found
kill: usage: kill [-s sigspec | -n signum | -sigspec] pid | jobspec ... or kill -l [sigspec]
```
I can't figure out how to fix these issues any help would be appreciated.
