From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nnn: include desktop icon, build with emoji, unbreak nerdfonts icons
Date: Sun, 07 May 2023 08:05:21 +0000
Message-ID: <230466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230466
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nnn includes a [desktop icon](https://github.com/jarun/nnn/wiki/Advanced-use-cases#desktop-integration), but this is not currently included.

nnn supports building with [emojis](https://github.com/jarun/nnn/wiki/Advanced-use-cases#to-enable-emojis), but this is not supported.

Nerdfonts has been recently updated to 3.0, this partially broke the icons in nnn. A fix is already [avaliable](https://github.com/jarun/nnn/commit/20e944f5e597239ed491c213a634eef3d5be735e), this should be backported.

It would be nice to have all of this

--> @jfrankenau @Br1ght0ne @sikmir

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230466
