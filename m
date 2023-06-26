From: "chadcatlett" <chadcatlett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME and Hyprland Incompatible on NixOS
Date: Mon, 26 Jun 2023 15:33:15 +0000
Message-ID: <239886.c1607729982@nixpkgs.nixlore.dev>
In-Reply-To: <239886@nixpkgs.nixlore.dev>
References: <239886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239886#issuecomment-1607729982
X-GitHub-Login: chadcatlett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paladhammika while I don't have any suggestions to improve your issue, I will say I've encountered a multitude of issues around having multiple things in xdg.portal.extraPortals. The 30+ second hangs when launching things, 1.5 minute hangs rebooting if I use the wrong combination of displaymanager and portal, etc.

The only thing I've found to fix it is to either ensure only one portal is ever activated or once logged in kill everything related to the portal and start the correct portal for the environment I'm using. It's a pain.
