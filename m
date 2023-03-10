From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] geekbench: 5.4.6 -> 6.0.1
Date: Fri, 10 Mar 2023 17:59:55 +0000
Message-ID: <220517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220517
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* geekbench: 5.4.6 -> 6.0.1
* geekbench5: 5.4.6 -> 5.5.1

* Note: At top-level, package name and version should be split by an underscore `_`. I'm not changing previous packages because I don't want to affect any use legacy usage. This will naturally be sorted out when these legacy packages are removed. So no need to bother about this.

* As this is a proprietary application, and user buys access to a specific version, I didn't want to make version 5 unavailable for someone only owns that version. Also benchmark might vary between versions. Anyway, didn't want to call the shot on this.

Reference packages at AUR: (for comparison)
* https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=geekbench
* https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=geekbench5

---
GitHub: https://github.com/NixOS/nixpkgs/pull/220517
base-commit: 4a0377b56ad94c807874bfda8a164299534d5d62
