From: "reirob" <reirob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pokerth in gnome3 crashes, but works in plasma5
Date: Thu, 28 May 2020 15:10:25 +0000
Message-ID: <89113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89113
X-GitHub-Login: reirob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**pokerth does not work in gnome 3, on NixOS 20.03**
Installed pokerth on 20.03, it works nicely in KDE (plasma5), but when I am in Gnome (gnome3) then it crashes

**To Reproduce**

1. On NixOS 20.03, log in to Gnome 3 Desktop
2. Open a terminal
3. Type pokerth
You should get:

> #> pokerth
> qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
> This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
> 
> Available platform plugins are: wayland-org.kde.kwin.qpa.
> 
> Aborted (core dumped)

**Expected behavior**
pokerth should start. It should be as well possible to start it without the terminal but from the gnome application start menu.

**Additional context**

I spoke with people in IRC on #nixos channel and they said that the issue is resolved in unstable and provided the link to this pull request: [](https://github.com/NixOS/nixpkgs/pull/84612).

And they adviced me to open this issue so that the solution might be backported to 20.03.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89113
