From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to launch on unstable
Date: Fri, 16 Jun 2023 18:50:59 +0000
Message-ID: <238101.c1595141174@nixpkgs.nixlore.dev>
In-Reply-To: <238101@nixpkgs.nixlore.dev>
References: <238101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238101#issuecomment-1595141174
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So unlike the previous issue, it seems much less universal. As configured in Jovian NixOS, the same version of steam launches fine.

I wonder if this would be caused by "impurities" coming from your current desktop environment.

Can you share details about your configuration, if not the whole system configuration outright?

E.g. the desktop environment in use, the session in use (important for desktops with X11 and wayland support), features enabled like portals and such.
