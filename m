From: "nat-418" <nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XFCE desktop slow start with various window managers
Date: Tue, 20 Jun 2023 07:16:42 +0000
Message-ID: <223982.c1598241515@nixpkgs.nixlore.dev>
In-Reply-To: <223982@nixpkgs.nixlore.dev>
References: <223982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223982#issuecomment-1598241515
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm having the exact same issue. What exactly did you do for your workaround? If I don't enable the xfce desktop and instead just download the panel and desktop manager, then launch them from a bare none+bspwm session (for example starting them from the bspwmrc) then the panel is broken - unable to add items and changes to settings don't persist after reboot etc.

I put these lines at the end of my `bspwmrc` :
```
xfce4-panel --disable-wm-check
xfdesktop --disable-wm-check
```
