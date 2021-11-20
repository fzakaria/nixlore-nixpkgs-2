From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcolor3 not working on wayland
Date: Sat, 20 Nov 2021 00:22:51 +0000
Message-ID: <146670.c974554687@nixpkgs.nixlore.dev>
In-Reply-To: <146670@nixpkgs.nixlore.dev>
References: <146670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146670#issuecomment-974554687
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I tried this. Same error message.

```
  xdg.portal.enable = true;
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  xdg.portal.wlr.enable = true;
```

I also tried adding`xdg.portal.gtkUsePortal = true;`, but no change.
