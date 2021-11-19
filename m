From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] rfkill: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:03 +0000
Message-ID: <146601.patch.d9d1fac2f594@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/d9d1fac2f59409b78d0234f2a52d933e36e349c2
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/os-specific/linux/rfkill/rfkill-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/rfkill/rfkill-hook.sh b/pkgs/os-specific/linux/rfkill/rfkill-hook.sh
index 75716e40daee..747ae149df67 100755
--- a/pkgs/os-specific/linux/rfkill/rfkill-hook.sh
+++ b/pkgs/os-specific/linux/rfkill/rfkill-hook.sh
@@ -1,4 +1,5 @@
 #!@shell@
+# shellcheck shell=bash
 
 # Executes a hook in case of a change to the
 # rfkill state. The hook can be passed as
