From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qt-5/modules/qtbase.nix: add configureFlags for cross
Date: Thu, 09 Mar 2023 09:47:07 +0000
Message-ID: <220313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220313
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This commit adds the `-device` and `-device-option` flags necessary for cross compilation to `configureFlags`.

It also adds the (one-entry at the moment) Rosetta Stone for QT-5 as a `let`-defined `qtPlatform` function which takes a nixpkgs platform and returns a QT-5 `mkspecs`-string.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220313
base-commit: 2abbfae038bfed20fec70280fb5e119a093a387c
