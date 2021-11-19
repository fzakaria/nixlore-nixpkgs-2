From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] sdlpop: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:58 +0000
Message-ID: <146601.patch.ffbb28058970@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/ffbb280589704e2674549e92ed2446564ff587f4
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/sd/sdlpop/prince.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sd/sdlpop/prince.sh b/pkgs/by-name/sd/sdlpop/prince.sh
index 698c347272a4..53cfc6d8d8c2 100644
--- a/pkgs/by-name/sd/sdlpop/prince.sh
+++ b/pkgs/by-name/sd/sdlpop/prince.sh
@@ -1,4 +1,5 @@
 #! @shell@
+# shellcheck shell=bash
 
 set -euo pipefail
 
