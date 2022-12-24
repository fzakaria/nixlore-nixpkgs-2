From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-shell hangs occasionally during alt-tab
Date: Sat, 24 Dec 2022 10:07:50 +0000
Message-ID: <207539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207539
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Rarely, gnome-shell hangs when using alt-tab. If I pkill gnome-shell over SSH or from a VT, I get back control of my system.

I've particularly encountered this while playing the game Beyond All Reason (which doesn't have full screen, the gnome-shell titlebar is visible at the top of the screen at all times). However, I have also encountered this while using firefox, vscode and a terminal window for the first time, none of them having any fullscreen-like behaviour.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use computer for a while
2. alt-tab

### Expected behavior

Alt tab should work.

### Screenshots

I don't have a screenshot of the stuck state, but the window selector UI widget is visible even with no keys pressed, and the screen is frozen in this state, the mouse can move, but the machine isn't responsive to inputs other than to switch to a VT.

### Additional context

There is nothing in dmesg to suggest a segfault.

### Notify maintainers

@nixos/gnome (I don't have a hint from the GitHub UI if I've written the team correctly, so pinging most recent maintainers from the list for good measure) @bobby285271 @maxeaubrey

### Metadata

I'm using a flake-based NixOS system on nixos-unstable @ 652e92b8064949a11bc193b90b74cb727f2a1405.
```
$ gnome-shell --version
GNOME Shell 43.2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207539
