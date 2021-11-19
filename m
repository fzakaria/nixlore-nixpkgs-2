From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] service-wrapper: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:04 +0000
Message-ID: <146601.patch.99ab51b396d5@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/99ab51b396d583363164d73af625e996627cd54f
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/se/service-wrapper/service-wrapper.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/service-wrapper/service-wrapper.sh b/pkgs/by-name/se/service-wrapper/service-wrapper.sh
index 2889adc18686..6b435955258b 100755
--- a/pkgs/by-name/se/service-wrapper/service-wrapper.sh
+++ b/pkgs/by-name/se/service-wrapper/service-wrapper.sh
@@ -1,4 +1,5 @@
 #!@shell@
+# shellcheck shell=bash
 
 ###########################################################################
 # /usr/bin/service
