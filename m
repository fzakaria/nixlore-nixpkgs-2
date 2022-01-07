From: "engblom" <engblom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mesa backporting
Date: Fri, 07 Jan 2022 15:10:42 +0000
Message-ID: <153859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153859
X-GitHub-Login: engblom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa 21.2.x (which is in nixos-21.11) is buggy and on some hardware it causes strange glitches in graphics for example when going through menus in Firefox. The same happens also in other distros that got this version.

Mesa 21.3.x (which is in nixos-unstable) fixes the problem. Please backport Mesa 21.3.x to nixos-21.11.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153859
