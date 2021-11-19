From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] unrar-wrapper: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:31 +0000
Message-ID: <146601.patch.200a6bc0207d@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/200a6bc0207daf7aa829f6f001e424d4d51bf8b7
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/by-name/un/unrar-wrapper/setup-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/un/unrar-wrapper/setup-hook.sh b/pkgs/by-name/un/unrar-wrapper/setup-hook.sh
index 41d6a5cd217b..ee86d152597b 100644
--- a/pkgs/by-name/un/unrar-wrapper/setup-hook.sh
+++ b/pkgs/by-name/un/unrar-wrapper/setup-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 unpackCmdHooks+=(_tryUnrar)
 _tryUnrar() {
     if ! [[ "$curSrc" =~ \.rar$ ]]; then return 1; fi
