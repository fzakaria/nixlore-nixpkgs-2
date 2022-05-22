From: "Lyndeno" <Lyndeno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting xdg.portal.gtkUsePortal=true causes a significant delay when starting a GNOME session
Date: Sun, 22 May 2022 04:17:25 +0000
Message-ID: <135898.c1133815227@nixpkgs.nixlore.dev>
In-Reply-To: <135898@nixpkgs.nixlore.dev>
References: <135898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135898#issuecomment-1133815227
X-GitHub-Login: Lyndeno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to still not be resolved. I have not tried setting ```gtkUsePortal = false``` yet to confirm however.

> Facing the same issue, X11 GNOME 40.1, even `gdm` seems to be affected No related logs found

What issues were you experiencing with gdm? I am experiencing this thing on unstable where when the screen times out while in gnome, I'll wake the screen to find the tty is switched to the gdm lock screen. I have to switch the tty back to my current gnome session.
