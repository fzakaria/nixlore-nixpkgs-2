From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Remove wlroots_0_12 (tracking issue)
Date: Thu, 08 Apr 2021 18:11:24 +0000
Message-ID: <118838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118838
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've temporarily introduced `wlroots_0_12` as part of #116544 to avoid breaking some reverse dependencies. The affected attributes should switch to `wlroots` when possible (usually a new upstream release). There's no hurry but let's use this issue to track the current progress.

`wlroots_0_12`:
- [x] phoc #151519
- [x] cage (https://github.com/Hjdskes/cage/pull/174): #119615
- [x] hikari (https://hub.darcs.net/raichoo/hikari/patch/43e289a3d2974c2347c65ae2a0882892e687e93f and https://hub.darcs.net/raichoo/hikari/patch/736754fcf88bebcabb5dccb2801cb384dbc7588d): #120985
- [x] waybox (https://github.com/wizbright/waybox/commit/309ccd2faf08079e698104b19eff32b3a255b947): #123013
- [x] wayfire (supported since https://github.com/WayfireWM/wayfire/commit/b377906b8fd7f01d482db88cfb06a81c3ebe66a7): #121110
- [x] wio (~~nothing so far~~, turns out the pending patches on the ML should fix the build with wlroots 0.13): #123014
- [x] cagebreak (https://github.com/project-repo/cagebreak/commit/b989fe50f08d77245b73790f52ea2cc730b94b4e and additional commits): ~~#119963~~ #121652 (~~TODO: Fix VM test~~)

`wlroots_0_13`:
- [x] sway: #128036
- [x] hikari (downstream patches: https://cgit.freebsd.org/ports/diff/x11-wm/hikari/files/patch-wlroots-0.14?id=f2820b6cc2170feef17989c422f2cf46644a5b57): #128122
- [x] wio (https://git.sr.ht/~primeos/wio/commit/9d5093c019f6966b8ee0dba1da3361a761d04bcc, send via git-send-email to @AndersonTorres, https://github.com/primeos/nixpkgs/commit/68acf441853f95cc148c0bef7e7b1da5e7025f8c): #128220

---
GitHub: https://github.com/NixOS/nixpkgs/issues/118838
