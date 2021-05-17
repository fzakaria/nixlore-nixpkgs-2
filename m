From: "timsofteng" <timsofteng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Viber crashes under wayland
Date: Mon, 17 May 2021 11:11:22 +0000
Message-ID: <123352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123352
X-GitHub-Login: timsofteng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Viber doesn't work on sway. I get this error:
viber
qt.qpa.wayland: Failed to load client buffer integration: "wayland-egl"
qt.qpa.wayland: Available client buffer integrations: ()
failed to acquire GL context to resolve capabilities, using defaults..
qt.qpa.wayland: No shell integration named "xdg-shell" found
qt.qpa.wayland: No shell integration named "xdg-shell-v6" found
qt.qpa.wayland: No shell integration named "wl-shell" found
qt.qpa.wayland: No shell integration named "ivi-shell" found
qt.qpa.wayland: Loading shell integration failed.
qt.qpa.wayland: Attempted to load the following shells ("xdg-shell", "xdg-shell-v6", "wl-shell", "ivi-shell")

**To Reproduce**
Steps to reproduce the behavior:
1. Install sway.
2. Run viber inside of terminal emulator.

**Expected behavior**
Should work:)

**Screenshots**
![image](https://user-images.githubusercontent.com/51912173/118479301-877b4400-b719-11eb-97db-de09d763e271.png)

**Notify maintainers**
@jagajaga

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123352
