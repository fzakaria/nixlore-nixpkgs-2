From: "wozeparrot" <wozeparrot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME and Hyprland Incompatible on NixOS
Date: Mon, 26 Jun 2023 19:59:46 +0000
Message-ID: <239886.c1608149180@nixpkgs.nixlore.dev>
In-Reply-To: <239886@nixpkgs.nixlore.dev>
References: <239886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239886#issuecomment-1608149180
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling GNOME should pull in `xdg-desktop-portal-gnome` which is specifically not recommended to be enabled with `xdg-desktop-portal-hyprland` https://wiki.hyprland.org/Useful-Utilities/Hyprland-desktop-portal/

Maybe there should be a warning if there are extra portals enabled? Not sure if that's possible with the way modules are merged.
