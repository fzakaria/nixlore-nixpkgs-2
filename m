From: "bct" <bct@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cura needs updated to 5.1
Date: Fri, 11 Aug 2023 13:52:09 +0000
Message-ID: <186570.c1674830441@nixpkgs.nixlore.dev>
In-Reply-To: <186570@nixpkgs.nixlore.dev>
References: <186570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186570#issuecomment-1674830441
X-GitHub-Login: bct
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The AppImage approach works for me after adding 

```
xdg.portal.enable = true;
xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
```

and rebooting.
Prior to that Cura would segfault when I tried to open a file.
