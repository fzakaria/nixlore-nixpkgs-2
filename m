From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] rpmextract: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:10 +0000
Message-ID: <146601.patch.e9b3fee884e2@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/e9b3fee884e2d0dbcba3a64e10ceb6fdd947dd3a
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/rp/rpmextract/rpmextract.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rp/rpmextract/rpmextract.sh b/pkgs/by-name/rp/rpmextract/rpmextract.sh
index 6ebfa251955d..896fbe0276fc 100644
--- a/pkgs/by-name/rp/rpmextract/rpmextract.sh
+++ b/pkgs/by-name/rp/rpmextract/rpmextract.sh
@@ -1,4 +1,5 @@
 #!@shell@ -e
+# shellcheck shell=bash
 
 if [ "$1" = "" ]; then
   echo "usage: rpmextract package_name..." 1>&2
