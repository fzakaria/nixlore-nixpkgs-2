From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] opensp: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:21 +0000
Message-ID: <146601.patch.5761c84d762c@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/5761c84d762c8026659723689dadbf0cd6e50b89
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/by-name/op/opensp/setup-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/opensp/setup-hook.sh b/pkgs/by-name/op/opensp/setup-hook.sh
index 5bace3c66889..33542999bce5 100644
--- a/pkgs/by-name/op/opensp/setup-hook.sh
+++ b/pkgs/by-name/op/opensp/setup-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 addSGMLCatalogs () {
       if test -d $1/sgml/dtd; then
           for i in $(find $1/sgml/dtd -name docbook.cat); do
