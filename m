From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 ignore theme change using gsettings
Date: Wed, 13 Apr 2022 22:15:09 +0000
Message-ID: <168485.c1098535160@nixpkgs.nixlore.dev>
In-Reply-To: <168485@nixpkgs.nixlore.dev>
References: <168485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168485#issuecomment-1098535160
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far I understand from sway wiki, precisely the recommended workaround is using `gsettings`: https://github.com/swaywm/sway/wiki/GTK-3-settings-on-Wayland/#setting-values-in-gsettings

Also in Archlinux wiki I read:
> gsettings is queried for [Wayland](https://wiki.archlinux.org/title/Wayland) sessions. (...) Changes to this entry are instant and affect all GTK applications.

https://wiki.archlinux.org/title/Dark_mode_switching#gsettings
