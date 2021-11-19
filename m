From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] abuse: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:54 +0000
Message-ID: <146601.patch.ac18c0b0424a@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/ac18c0b0424aeae8331d0441b95a1eb54a866025
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/ab/abuse/abuse.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ab/abuse/abuse.sh b/pkgs/by-name/ab/abuse/abuse.sh
index de837d27181f..459e80495559 100644
--- a/pkgs/by-name/ab/abuse/abuse.sh
+++ b/pkgs/by-name/ab/abuse/abuse.sh
@@ -1,4 +1,5 @@
 #! @shell@
+# shellcheck shell=bash
 
 if grep datadir ~/.abuse/abuserc &>/dev/null; then
   if [ ! -d "$(grep datadir ~/.abuse/abuserc | cut -d= -f2)" ]; then
