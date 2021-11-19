From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] dns-root-data: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:41 +0000
Message-ID: <146601.patch.4dbe53e708a7@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/4dbe53e708a78fdb5d726eb4c457cf88ef5fc6c1
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/dn/dns-root-data/update-root-key.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dn/dns-root-data/update-root-key.sh b/pkgs/by-name/dn/dns-root-data/update-root-key.sh
index 9a3141aef197..ae0547e6db94 100755
--- a/pkgs/by-name/dn/dns-root-data/update-root-key.sh
+++ b/pkgs/by-name/dn/dns-root-data/update-root-key.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p busybox unbound
+# shellcheck shell=bash
 
 TMP=`mktemp`
 unbound-anchor -a "$TMP"
