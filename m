From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: picard crashes: Could not find the Qt platform plugin "xcb"
Date: Sat, 03 Oct 2020 10:43:53 +0000
Message-ID: <99458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99458
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Picard is broken in current versions of `master` like 4e71acfe0032d6240fc7c261fb4007e72df82b4a:

~~~~
~ $ picard
qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

zsh: abort (core dumped)  picard
~~~~~

According to `git bisect`, the tool was broken by commit 7abb57c7b5eaa9aa34ea289fc1e23ed259547bdb from @jorsn.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99458
