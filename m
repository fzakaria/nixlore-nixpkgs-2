From: "maydayv7" <maydayv7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting xdg.portal.gtkUsePortal=true causes a significant delay when starting a GNOME session
Date: Sat, 18 Jun 2022 09:39:02 +0000
Message-ID: <135898.c1159410139@nixpkgs.nixlore.dev>
In-Reply-To: <135898@nixpkgs.nixlore.dev>
References: <135898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135898#issuecomment-1159410139
X-GitHub-Login: maydayv7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What issues were you experiencing with gdm?.

GDM takes almost 3x the amount of time to load in, as well as about 5x the amount of time to start session after login. Memory usage shoots up from about 600MB on idle to 2.4GB. Suspension sometimes crashes the system, TTY switching sometimes logs out session. None of these problems occur when `gtkUsePortal = false`

On GNOME 42, NixOS 22.05
