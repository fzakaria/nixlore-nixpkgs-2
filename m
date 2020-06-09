From: "vanschelven" <vanschelven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox: shared clipboard does not work
Date: Tue, 09 Jun 2020 17:37:32 +0000
Message-ID: <89923.c641467380@nixpkgs.nixlore.dev>
In-Reply-To: <89923@nixpkgs.nixlore.dev>
References: <89923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89923#issuecomment-641467380
X-GitHub-Login: vanschelven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a further attempt at getting at the source of this I replaced my rather non-standard xmonad setup with a (presumably) more standard gnome setup... but to no avail:

before:

```
  services.xserver.windowManager.xmonad.enable = true;
  services.xserver.windowManager.xmonad.enableContribAndExtras = true;
  services.xserver.windowManager.default = "xmonad";
```

after:
```
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome3.enable = true;
```
