From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Console app (and others) freeze when maximized ongnome 43.1 nixos 22.11
Date: Wed, 23 Nov 2022 15:40:18 +0000
Message-ID: <202503.c1325273685@nixpkgs.nixlore.dev>
In-Reply-To: <202503@nixpkgs.nixlore.dev>
References: <202503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202503#issuecomment-1325273685
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using Wayland or X11 session? (See e.g. `$XDG_SESSION_TYPE` environment variable.)

I can reproduce this consistently on unstable as well with GNOME Terminal, Boxes, Console and gedit (all GTK 3 apps) but not with GNOME Text Editor, Control Center or Calculator (GTK 4).

GTK version: 3.24.34
GNOME Shell (X11)
