From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME 42: On-screen keyboard broken
Date: Wed, 11 May 2022 23:12:59 +0000
Message-ID: <172629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172629
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In GNOME 42 in Tablet mode the on-screen keyboard (OSK) is very broken. On Gnome's own UI it shows up but was not reacting to touches (that was https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/5273, https://github.com/NixOS/nixpkgs/pull/169429), but on normal applications (tried GTK3, GTK4 and QT5) it doesn't even show up. When manually enabling it through accessibility options it doesn't show up either. The gesture is broken upstream (https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/5335), but it not working at all is AFAIK a NixOS issue.

This should really be fixed for 22.05 as otherwise this release is basically unusable on 2-in-1s and tablets.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use a Tablet or a 2-in-1 (with SW_TABLET_MODE working) in tablet mode
2. Open a GTK3 (known-working) application and tap into a text field
3. Use the swipe gesture to pull up the text field

### Expected behavior
The On-screen keyboard should appear and take touch input.

### Notify maintainers
@bobby285271
@hedning
@jtojnar
@dasj19
@maxeaubrey

### Metadata
Not currently on the machine, was running nixos-unstable from ~7 days ago with my backport for the first issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/172629
