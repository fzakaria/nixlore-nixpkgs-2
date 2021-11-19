From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] freeorion: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:57 +0000
Message-ID: <146601.patch.6096f297ea57@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/6096f297ea57e398cbcc04fc44d6d3cc97b666d7
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/fr/freeorion/fix-paths.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/freeorion/fix-paths.sh b/pkgs/by-name/fr/freeorion/fix-paths.sh
index def017ddc5b0..6c356fc731b7 100644
--- a/pkgs/by-name/fr/freeorion/fix-paths.sh
+++ b/pkgs/by-name/fr/freeorion/fix-paths.sh
@@ -1,4 +1,5 @@
 #!@shell@
+# shellcheck shell=bash
 
 if [ -e ~/.config/freeorion/config.xml ]; then
   @libxsltBin@/bin/xsltproc -o ~/.config/freeorion/config.xml @out@/share/freeorion/fix-paths.xslt ~/.config/freeorion/config.xml
