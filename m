From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ibus: Do not force ibus input method module on GTK
Date: Sun, 25 Oct 2026 00:25:55 +0000
Message-ID: <201815.c6391396656@nixpkgs.nixlore.dev>
In-Reply-To: <201815@nixpkgs.nixlore.dev>
References: <201815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201815#issuecomment-6391396656
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually I must have misremembered. The [autodetection code is in GSD](https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/blob/master/plugins/xsettings/gsd-xsettings-manager.c#L1336) meaning this only applies to GNOME sessions. Has this been tested outside of GNOME? Or should this be limited to only when GNOME is enabled?

I believe this has been sufficiently tested now. The relevant autodetection code is in GTK's `gtkimmodule.c` from what I can tell.
