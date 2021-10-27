From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable SEEK_HOLE in coreutils 9.0
Date: Wed, 27 Oct 2021 18:51:37 +0000
Message-ID: <143208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143208
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

#143097 will disable SEEK_HOLE in coreutils to fix regressions on ZFS (and potentially other filesystems?).
This issue is to track progress on us re-enabling the feature since it gives us a potential performance boost.
This issue is also to move the discussion around this problem from #141684 since it will probably outlive the staging-next cycle.

Useful links (maintainers feel free to edit and add):
- coreutils bump: #139541
- staging-next PR where the issue surfaced: #141684
- PR that downgrades coreutils for Darwin: #142836
- PR that disables SEEK_HOLE in cp: #143097
- ZFS issue: https://github.com/openzfs/zfs/issues/11900
- Golang issue: https://github.com/golang/go/issues/48636
- Coreutils issue: https://debbugs.gnu.org/cgi/bugreport.cgi?bug=51433

---
GitHub: https://github.com/NixOS/nixpkgs/issues/143208
