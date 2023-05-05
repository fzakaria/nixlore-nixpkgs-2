From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/25] qutebrowser: enable cross compilation
Date: Fri, 05 May 2023 19:10:15 +0000
Message-ID: <230171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230171
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


This is is -- the finish line.  I cross compiled 100% of the software on my laptop today -- all the way from the reset vector (coreboot) to my preferred web browser (qutebrowser).

###### Description of changes

This PR successfully builds `pkgsCross.aarch64-multiplatform.qutebrowser` and all of its dependencies (pyqt, qt-5, wayland, etc) from an `x86_64-linux` builder.

It works, but still needs cleanup -- especially the two `[DONTMERGE]` commits.

###### Things done

- Built on platform(s)
  - [x] aarch64-linux (from `x86_64-linux`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/230171
base-commit: bda5d72071cf69b90272f5c87af5090c2052f19f
