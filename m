From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg libinput configuration is ignored
Date: Tue, 23 Aug 2022 16:50:01 +0000
Message-ID: <188046.c1224336832@nixpkgs.nixlore.dev>
In-Reply-To: <188046@nixpkgs.nixlore.dev>
References: <188046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188046#issuecomment-1224336832
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for the pointer.
> 
> In my case:
> 
> ```
> ls: cannot access '/etc/X11/xorg.conf': No such file or directory
> ```
> 
> `egrep -ir 'click|natural' /etc/X11/*` returns nothing (and looking in `/etc/*` they don't appear anywhere except my configuration.nix).
> 
> I have no `/var/log/Xorg.0.log`, so I guess it only goes to the systemd journal. I don't see those options appearing in the `journalctl` output, which I assume it would be.
> 
> It's hard to tell if the options are somehow present somewhere anyway, as I'm using gdm+gnome until I can get the touchpad properly configured without it, and gnome has it's own settings for these iirc.

I think that is the issue then, because I definitively have a `/etc/X11/xorg.conf` file.

Maybe the issue is your display manager? I don't use one.
