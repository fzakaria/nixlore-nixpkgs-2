From: "alternateved" <alternateved@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tidal-hifi: patch out Exec's absolute path in .desktop file
Date: Mon, 22 Aug 2022 06:53:33 +0000
Message-ID: <186130.c1221927152@nixpkgs.nixlore.dev>
In-Reply-To: <186130@nixpkgs.nixlore.dev>
References: <186130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186130#issuecomment-1221927152
X-GitHub-Login: alternateved
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It clocks in at 3.7M

That size is much better, though I question the need to create and maintain separate package just for resizing `tidal-hifi` icons.

I do not use `tidal-hifi` with icons, since most of the listening I do with window manager, so I never noticed that those are broken. 

I wonder if this could be fixed upstream as developer of `tidal-hifi` is pretty active and helpful. If not, then maybe lets use `imagemagick` as this is a popular dependency of many packages already (not confirmed, just a hunch).
