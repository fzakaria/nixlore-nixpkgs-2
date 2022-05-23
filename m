From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build weston demo clients
Date: Mon, 23 May 2022 05:49:04 +0000
Message-ID: <174076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174076
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I want to test my Wayland setup, so i searched for an glxgears alternative, which seem to be weston-gears. It is not included in the package.

Please add the client demos:

- 'weston-terminal' is a simple terminal emulator, not very compliant at all, but works well enough for bash
- 'weston-flower' draws a flower on the screen, testing the frame protocol
- 'weston-gears' glxgears, but for wayland
- 'weston-smoke' tests SHM buffer sharing
- 'weston-image' loads the image files passed on the command line and shows them
- 'weston-view' does the same for pdf files
- 'weston-resizor' demonstrates smooth window resizing (use up and down keys)
- 'weston-eventdemo' reports libtoytoolkit's events to console (see weston-eventdemo --help)

https://wayland.freedesktop.org/building.html
https://gitlab.freedesktop.org/wayland/weston/-/tree/main/clients

## Technical details

cc @primeos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174076
