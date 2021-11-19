From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] documentation-highlighter: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:59 +0000
Message-ID: <146601.patch.e82952ceaf5b@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/e82952ceaf5bef27162a22137d23b732d0028d3a
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/misc/documentation-highlighter/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/misc/documentation-highlighter/update.sh b/pkgs/misc/documentation-highlighter/update.sh
index 8d44e9ddd9a1..19fe1a24be44 100755
--- a/pkgs/misc/documentation-highlighter/update.sh
+++ b/pkgs/misc/documentation-highlighter/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl -p unzip
+# shellcheck shell=bash
 
 set -eu
 set -o pipefail
