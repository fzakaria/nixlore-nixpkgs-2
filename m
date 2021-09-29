From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <git@samuelgrf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] common-updater-scripts/list-git-tags: don't print commands
Date: Wed, 29 Sep 2021 14:15:25 +0000
Message-ID: <139913.patch.9a1bf524f52c@nixpkgs.nixlore.dev>
In-Reply-To: <139913@nixpkgs.nixlore.dev>
References: <139913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139913/commits/9a1bf524f52cc662abf85b2737f7d0f5037bb85f
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/common-updater/scripts/list-git-tags | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/common-updater/scripts/list-git-tags b/pkgs/common-updater/scripts/list-git-tags
index ff09671c7cb0..61658342c3a5 100755
--- a/pkgs/common-updater/scripts/list-git-tags
+++ b/pkgs/common-updater/scripts/list-git-tags
@@ -1,4 +1,4 @@
-#! /bin/sh -x
+#! /bin/sh
 
 # lists all available tags from a git repository
 
