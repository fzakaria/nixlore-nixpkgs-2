From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] boot: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:21 +0000
Message-ID: <146601.patch.629f81a28fa2@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/629f81a28fa2422df62a13cc5cdd2d0e2a1c92f3
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 nixos/modules/system/boot/stage-2-init.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/stage-2-init.sh b/nixos/modules/system/boot/stage-2-init.sh
index cb7cec2afece..2b5f9db8f697 100755
--- a/nixos/modules/system/boot/stage-2-init.sh
+++ b/nixos/modules/system/boot/stage-2-init.sh
@@ -1,4 +1,5 @@
 #! @shell@
+# shellcheck shell=bash
 
 systemConfig=@systemConfig@
 
