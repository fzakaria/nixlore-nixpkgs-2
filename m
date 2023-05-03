From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-desktop-portal-gtk: remove gnome-settings-daemon
Date: Wed, 03 May 2023 16:55:24 +0000
Message-ID: <229600.c1533380558@nixpkgs.nixlore.dev>
In-Reply-To: <229600@nixpkgs.nixlore.dev>
References: <229600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229600#issuecomment-1533380558
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`buildPortalsInGnome` will be `true` when `xdg-desktop-portal-gnome` is not installed, which should be the case on Sway. So making it conditional on that will not help you.

And the xsettings schema controls various settings like font-family in GTK apps on X11. Though I am not sure if it will be set by synchronized by anything – on GNOME this is handled by gnome-settings-daemon.

Also please keep the comment.
