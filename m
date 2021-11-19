From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] p7zip: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:34 +0000
Message-ID: <146601.patch.b36939eb062c@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/b36939eb062c303e805ce675302ae62dda2e2b33
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/by-name/p7/p7zip/setup-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/p7/p7zip/setup-hook.sh b/pkgs/by-name/p7/p7zip/setup-hook.sh
index 4dc88f07c0bd..844a87a9d95b 100644
--- a/pkgs/by-name/p7/p7zip/setup-hook.sh
+++ b/pkgs/by-name/p7/p7zip/setup-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 unpackCmdHooks+=(_try7zip)
 _try7zip() {
     if ! [[ "$curSrc" =~ \.7z$ ]]; then return 1; fi
