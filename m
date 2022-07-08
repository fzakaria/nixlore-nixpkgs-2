From: "Rotaerk" <Rotaerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fcitx5 package sets environment variables incorrectly?
Date: Fri, 08 Jul 2022 05:01:05 +0000
Message-ID: <180628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180628
X-GitHub-Login: Rotaerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having trouble getting fcitx5 to work, and one thing I noticed is that the GTK_IM_MODULE, QT_IM_MODULE, and XMODIFIERS environment variables are set to `fcitx`, whereas I think they're supposed to be set to `fcitx5`, at least according to https://wiki.archlinux.org/title/Fcitx5.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180628
