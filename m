From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Keyboard backlight OSD on gnome is not showing up
Date: Fri, 06 Jan 2023 21:44:05 +0000
Message-ID: <209309.c1374169347@nixpkgs.nixlore.dev>
In-Reply-To: <209309@nixpkgs.nixlore.dev>
References: <209309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209309#issuecomment-1374169347
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the backlight adjusted and just the OSD not shown?

Apparently, g-s-d is the responsible component for displaying it: https://github.com/GNOME/gnome-settings-daemon/blob/f47dbce92a636406aa20636f83838ac079282c4e/plugins/media-keys/gsd-media-keys-manager.c#L2107
