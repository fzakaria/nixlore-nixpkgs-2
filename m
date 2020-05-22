From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/18] lvm2: remove unused default.upstream file
Date: Fri, 22 May 2020 01:36:53 +0000
Message-ID: <88565.patch.c7fb00e30ed7@nixpkgs.nixlore.dev>
In-Reply-To: <88565@nixpkgs.nixlore.dev>
References: <88565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88565/commits/c7fb00e30ed7aa9b8bbd94d41928c2b82321d846
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lvm2/default.upstream | 4 ----
 1 file changed, 4 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/lvm2/default.upstream

diff --git a/pkgs/os-specific/linux/lvm2/default.upstream b/pkgs/os-specific/linux/lvm2/default.upstream
deleted file mode 100644
index 1e5aaf5ab5cf..000000000000
--- a/pkgs/os-specific/linux/lvm2/default.upstream
+++ /dev/null
@@ -1,4 +0,0 @@
-url ftp://sources.redhat.com/pub/lvm2/
-version_link '[.]tgz$'
-version '.*[^0-9.][^.]*[.]([0-9.]+)[.].*' '\1'
-do_overwrite () { do_overwrite_just_version; }
