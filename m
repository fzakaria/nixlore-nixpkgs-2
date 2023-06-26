From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME and Hyprland Incompatible on NixOS
Date: Mon, 26 Jun 2023 20:03:53 +0000
Message-ID: <239886.c1608157897@nixpkgs.nixlore.dev>
In-Reply-To: <239886@nixpkgs.nixlore.dev>
References: <239886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239886#issuecomment-1608157897
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wozeparrot Hyprland actually checks `/usr/share/xdg-desktop-portal/portals` for portals other than xdph, and displays a warning if they're found. I just recently learned about its existence, so we could patch it to look in `$XDG_DESKTOP_PORTAL_DIR` instead.
