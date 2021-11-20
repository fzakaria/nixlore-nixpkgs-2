From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcolor3 not working on wayland
Date: Sat, 20 Nov 2021 02:08:44 +0000
Message-ID: <146670.c974575404@nixpkgs.nixlore.dev>
In-Reply-To: <146670@nixpkgs.nixlore.dev>
References: <146670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146670#issuecomment-974575404
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh.

```
❯ systemctl --user status xdg-desktop-portal.service
○ xdg-desktop-portal.service - Portal service
     Loaded: loaded (/etc/systemd/user/xdg-desktop-portal.service; static)
     Active: inactive (dead)
```

After restarting ALL three (`xdg-desktop-portal{,-wlr,-gtk}`), it now works, I color-dropper-ed succesfully. (It seems that I do set `XDG_CURRENT_DESKOP=sway` system-wide, or at least it's set in my current session, just to try and hit all the points)
