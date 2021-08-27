From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting xdg.portal.gtkUsePortal=true causes a significant delay when starting a GNOME session
Date: Fri, 27 Aug 2021 12:26:54 +0000
Message-ID: <135898.c907165296@nixpkgs.nixlore.dev>
In-Reply-To: <135898@nixpkgs.nixlore.dev>
References: <135898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135898#issuecomment-907165296
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this on Wayland or X11?

Portals seem to be a bit wonky on KDE (Wayland) too, as screensharing (obs, teams; for some bizarre reason discord does not have a problem there) complains about the relevant protocol not being supported although the compositor clearly advertises it. Maybe GNOME is trying to find some services and blocking until it times out?
