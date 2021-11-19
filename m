From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] unrar: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:32 +0000
Message-ID: <146601.patch.b9c09606944d@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/b9c09606944d32ac805397241ca2cdbd145a2084
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/by-name/un/unrar/setup-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/un/unrar/setup-hook.sh b/pkgs/by-name/un/unrar/setup-hook.sh
index 41d6a5cd217b..ee86d152597b 100644
--- a/pkgs/by-name/un/unrar/setup-hook.sh
+++ b/pkgs/by-name/un/unrar/setup-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 unpackCmdHooks+=(_tryUnrar)
 _tryUnrar() {
     if ! [[ "$curSrc" =~ \.rar$ ]]; then return 1; fi
