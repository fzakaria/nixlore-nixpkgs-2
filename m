From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcolor3 not working on wayland
Date: Tue, 23 Nov 2021 18:23:37 +0000
Message-ID: <146670.c976974363@nixpkgs.nixlore.dev>
In-Reply-To: <146670@nixpkgs.nixlore.dev>
References: <146670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146670#issuecomment-976974363
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$  strings /proc/$(systemctl show --property MainPID --value --user xdg-desktop-portal.service)/environ | grep XDG_CURRENT_DESKTOP
XDG_CURRENT_DESKTOP=sway
```
