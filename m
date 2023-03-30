From: "nat-418" <nat-418@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XFCE desktop slow start with various window managers
Date: Thu, 30 Mar 2023 23:09:59 +0000
Message-ID: <223982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223982
X-GitHub-Login: nat-418
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description
When using certain window managers like bspwm and fvwm, xfdesktop and xfce4-panel are slow to start on login.

### Steps To Reproduce
1. Enable XFCE desktop
2. Enable bspwm window manager
3. Log in with xfce+bspwm session

### Expected behavior
XFCE panel and desktop should start immediately. 


### Additional context
I have fixed this problem by disabling the enableDesktop option and manually installing xfce.xfdesktop and xfce.xfce4-panel. I then execute them with the --disable-wm-check flag and everything works normally.

*Adding the above flag resolves this issue* when using non-xfwm window managers. I just don't know how to modify the option code and make a PR to do it myself. If that flag could be added to the xfdesktop and panel start when a non-xfwm window manager session is launched, it would fix this bug. 

### Notify maintainers
@teams.xfce.members: @romildo @muscaln

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223982
