From: "cas1no" <cas1no@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lxqt-panel/plugin-kbindicator issue
Date: Mon, 10 Jul 2023 23:52:54 +0000
Message-ID: <242731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242731
X-GitHub-Login: cas1no
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I use the `kbindicator` widget, I cannot see the current layout and see only the sign `??`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `LXQT`.
2. Thru `Keyboard and Mouse` add some layouts.
3. Add the `kbindicator` widget to the panel.
4. Switch the layout.

### Expected behavior
On the panel I should see something like `US`, `UA`, `PL`, etc. for different layouts.

### Additional context
It happens as the path to the file `evdev.xml` is hard-coded in the widget:
https://github.com/lxqt/lxqt-panel/blob/d3fcec6e81bf57b933f75e13e0d2dface11ed071/plugin-kbindicator/src/x11/kbdlayout.cpp#L248

### Notify maintainers
@romildo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242731
