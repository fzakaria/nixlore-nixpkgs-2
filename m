From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xdg-desktop-portal 1.8.0 crashing (under Sway?)
Date: Mon, 09 Nov 2020 09:44:08 +0000
Message-ID: <101297.c723896604@nixpkgs.nixlore.dev>
In-Reply-To: <101297@nixpkgs.nixlore.dev>
References: <101297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101297#issuecomment-723896604
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There does not really seem to be a place where the call can fail:

https://github.com/flatpak/xdg-desktop-portal-gtk/blob/5e45e780eecacfe199ee9582cce4c54a27ce186f/src/settings.c#L141-L143

I guess the next step would be monitoring the session bus with `dbus-monitor` or `bustle` and seeing what the portal implementation sends across the wire.
