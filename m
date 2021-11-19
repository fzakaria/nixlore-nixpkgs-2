From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] lsb-release: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:02 +0000
Message-ID: <146601.patch.8af22f9ea4ad@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/8af22f9ea4ad07d0cdb89ca03cc8fd5d95ccfdbf
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/ls/lsb-release/lsb_release.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ls/lsb-release/lsb_release.sh b/pkgs/by-name/ls/lsb-release/lsb_release.sh
index 2031efc8b654..5433b0e9ab0a 100644
--- a/pkgs/by-name/ls/lsb-release/lsb_release.sh
+++ b/pkgs/by-name/ls/lsb-release/lsb_release.sh
@@ -1,4 +1,5 @@
 #! @runtimeShell@
+# shellcheck shell=bash
 
 set -o errexit
 set -o nounset
