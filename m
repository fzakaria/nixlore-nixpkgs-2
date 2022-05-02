From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bisected Regression: XWayland Broken
Date: Mon, 02 May 2022 22:09:51 +0000
Message-ID: <171320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171320
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000

Commit 7c4f9e0e249902418c1b5e42b0e4cdefd04917ac broke X applications for me. Since then it is impossible to execute any X application in the Plasma Wayland session. Plasma X11 works as expected.

The first time an X11 application is executed, it reports a variation of a connection error in a terminal and terminates. Subsequent attempts lead to a hanging process, and this persists until system reboot or a manual killing of the X process.

I am open to more questions, if needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171320
