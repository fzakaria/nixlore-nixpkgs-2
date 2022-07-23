From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.34-210 -> 2.35-163
Date: Sat, 23 Jul 2022 05:42:38 +0000
Message-ID: <182538.patch.272fc53af162@nixpkgs.nixlore.dev>
In-Reply-To: <182538@nixpkgs.nixlore.dev>
References: <182538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182538/commits/272fc53af162d1e4619d03987bc0701ec12d5df7
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...l-usage-of-BASH-or-BASH-in-installed.patch |  50 +++++++++---------
 .../libraries/glibc/2.34-master.patch.gz      | Bin 331458 -> 0 bytes
 .../libraries/glibc/2.35-master.patch.gz      | Bin 0 -> 230755 bytes
 pkgs/development/libraries/glibc/common.nix   |  37 +++----------
 4 files changed, 34 insertions(+), 53 deletions(-)
 delete mode 100644 pkgs/development/libraries/glibc/2.34-master.patch.gz
 create mode 100644 pkgs/development/libraries/glibc/2.35-master.patch.gz

[nixlore: this patch is 771332 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/libraries/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch b/pkgs/development/libraries/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
diff --git a/pkgs/development/libraries/glibc/2.34-master.patch.gz b/pkgs/development/libraries/glibc/2.34-master.patch.gz
diff --git a/pkgs/development/libraries/glibc/2.35-master.patch.gz b/pkgs/development/libraries/glibc/2.35-master.patch.gz
diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/272fc53af162d1e4619d03987bc0701ec12d5df7.patch
