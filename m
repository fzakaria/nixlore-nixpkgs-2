From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] GNOME 3.38
Date: Fri, 02 Oct 2020 20:27:51 +0000
Message-ID: <98316.c702942717@nixpkgs.nixlore.dev>
In-Reply-To: <98316@nixpkgs.nixlore.dev>
References: <98316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98316#issuecomment-702942717
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you manage to make it install the configs to $out/etc but read them from /etc at runtime?

No. Perhaps we should hard code `/etc/` here: https://gitlab.gnome.org/GNOME/gdm/blob/265b152f7a861946e0281e681bb02341b06af1a2/meson.build#L203 while the current sysconfdir is used for installing those files.
