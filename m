From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mpv on wayland shows broken cursor, like #181176
Date: Sun, 18 Feb 2024 00:07:55 +0000
Message-ID: <198192.c1950599776@nixpkgs.nixlore.dev>
In-Reply-To: <198192@nixpkgs.nixlore.dev>
References: <198192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198192#issuecomment-1950599776
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmmm. I used home-manager's [home.pointerCursor](https://github.com/nix-community/home-manager/blob/master/modules/config/home-cursor.nix) to configure the cursor (found that snipped in your configuration files), and by doing that, mpv respects the cursor properly. For some reason though, by default this is not the case for gnome with default settings. @jtojnar (I don't know who else from the gnome team to ping)
