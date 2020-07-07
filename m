From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: brasero: displays generinc icon when Alt-Tab'ing in Gnome
Date: Tue, 07 Jul 2020 14:36:36 +0000
Message-ID: <92585.c654908305@nixpkgs.nixlore.dev>
In-Reply-To: <92585@nixpkgs.nixlore.dev>
References: <92585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92585#issuecomment-654908305
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome-system-monitor` says I have Xwayland opened ... so I think so

I have just the following in configuration.nix

```
# Enable the Gnome Desktop Environment.
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome3.enable = true;
```

(I also have somethig that sets the color of the terminal to black, and changes the keyboard layout)
