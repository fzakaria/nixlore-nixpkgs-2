From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latte-dock clicking on items does nothing
Date: Sat, 25 Feb 2023 13:10:40 +0000
Message-ID: <212828.c1445117746@nixpkgs.nixlore.dev>
In-Reply-To: <212828@nixpkgs.nixlore.dev>
References: <212828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212828#issuecomment-1445117746
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Are you saying that latte-dock works perfectly well on NixOS on your side, in the current state? Can you share your nix config?

It's pretty generic. I have latte-dock in `environment.systemPackages` and KDE installed as per wiki:

```
  services.xserver.displayManager.sddm.enable = true;
  services.xserver.desktopManager.plasma5.enable = true;
```

This has worked with Radeon, Nvidia, and Intel graphics.

>EDIT: How do I install debug symbols on NixOS?

This might be tricky. Here are a couple of relevant links. I haven't tried this myself, mind you.

https://rski.github.io/2021/09/05/nix-debugging.html
https://nixos.wiki/wiki/Debug_Symbols

P.S. I use X11 only. Scrolled through this thread and didn't find any mentions of whether you test this with Xorg or Wayland.
