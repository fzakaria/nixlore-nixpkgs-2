From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] my-env: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:00 +0000
Message-ID: <146601.patch.5f6a34403b3a@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/5f6a34403b3a7fffade249ee2ab5b3ec9f252d5b
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/misc/my-env/loadenv.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/my-env/loadenv.sh b/pkgs/misc/my-env/loadenv.sh
index 1688d2f158fb..556f12387ba5 100644
--- a/pkgs/misc/my-env/loadenv.sh
+++ b/pkgs/misc/my-env/loadenv.sh
@@ -1,4 +1,5 @@
 #!@shell@
+# shellcheck shell=bash
 
 OLDPATH="$PATH"
 OLDTZ="$TZ"
@@ -19,4 +20,3 @@ if test $# -gt 0; then
 else
     exec @shell@
 fi
-
