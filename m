From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] gawk: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:22 +0000
Message-ID: <146601.patch.d1d9d9d1ec11@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/d1d9d9d1ec11cde0bca0b081b23321573c995680
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/tools/text/gawk/setup-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/gawk/setup-hook.sh b/pkgs/tools/text/gawk/setup-hook.sh
index d568cb8c7dd9..f80cf65e9662 100644
--- a/pkgs/tools/text/gawk/setup-hook.sh
+++ b/pkgs/tools/text/gawk/setup-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 local oldOpts="-u"
 shopt -qo nounset || oldOpts="+u"
 set +u
