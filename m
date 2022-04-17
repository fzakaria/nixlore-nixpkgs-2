From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [21.11] Can't Compose Email in Evolution (WebKitGtk issue)
Date: Sun, 17 Apr 2022 12:13:59 +0000
Message-ID: <168645.c1100863848@nixpkgs.nixlore.dev>
In-Reply-To: <168645@nixpkgs.nixlore.dev>
References: <168645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168645#issuecomment-1100863848
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a copy of `org.gnome.Evolution.desktop` in `~/.local/share/applications/` and replaced all `Exec=...` lines with `Exec=env WEBKIT_DISABLE_COMPOSITING_MODE=1 ...`. Quick and dirty workaround.
