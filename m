From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] glibc: 2.35-224 -> 2.37-8
Date: Thu, 06 Apr 2023 19:44:45 +0000
Message-ID: <225035.patch.b42ee8b81746@nixpkgs.nixlore.dev>
In-Reply-To: <225035@nixpkgs.nixlore.dev>
References: <225035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225035/commits/b42ee8b81746a38599148998aae69622189716ed
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://sourceware.org/pipermail/libc-alpha/2022-August/141193.html
Announcement: https://sourceware.org/pipermail/libc-alpha/2023-February/145190.html
---
 ...l-usage-of-BASH-or-BASH-in-installed.patch |  39 +++++++++---------
 .../libraries/glibc/2.35-master.patch.gz      | Bin 310704 -> 0 bytes
 .../libraries/glibc/2.37-master.patch.gz      | Bin 0 -> 9447 bytes
 pkgs/development/libraries/glibc/common.nix   |  16 +++----
 4 files changed, 28 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/libraries/glibc/2.35-master.patch.gz
 create mode 100644 pkgs/development/libraries/glibc/2.37-master.patch.gz

[nixlore: this patch is 441319 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch b/pkgs/development/libraries/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
diff --git a/pkgs/development/libraries/glibc/2.35-master.patch.gz b/pkgs/development/libraries/glibc/2.35-master.patch.gz
diff --git a/pkgs/development/libraries/glibc/2.37-master.patch.gz b/pkgs/development/libraries/glibc/2.37-master.patch.gz
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b42ee8b81746a38599148998aae69622189716ed.patch
