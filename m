From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcolor3 not working on wayland
Date: Mon, 22 Nov 2021 18:27:11 +0000
Message-ID: <146670.c975803286@nixpkgs.nixlore.dev>
In-Reply-To: <146670@nixpkgs.nixlore.dev>
References: <146670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146670#issuecomment-975803286
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$ echo $XDG_CURRENT_DESKTOP
sway

$ systemctl --user status xdg-desktop-portal.service
$ systemctl --user status xdg-desktop-portal-wlr.service
$ systemctl --user status xdg-desktop-portal-gtk.service

Still no functioning eyedropper.
