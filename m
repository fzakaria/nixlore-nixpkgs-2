From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] scripts: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:16 +0000
Message-ID: <146601.patch.ed1fa1f0b2c5@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/ed1fa1f0b2c5ba9d165996a73643183fdeb3fd0e
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 maintainers/scripts/db-to-md.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/db-to-md.sh b/maintainers/scripts/db-to-md.sh
index aa2a2775b6de..d9c2ee619c8e 100755
--- a/maintainers/scripts/db-to-md.sh
+++ b/maintainers/scripts/db-to-md.sh
@@ -1,5 +1,6 @@
 #! /usr/bin/env nix-shell
 #! nix-shell -I nixpkgs=. -i bash -p pandoc
+# shellcheck shell=bash
 
 # This script is temporarily needed while we transition the manual to
 # CommonMark. It converts DocBook files into our CommonMark flavour.
