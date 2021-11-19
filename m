From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] jitsi-videobridge: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:07 +0000
Message-ID: <146601.patch.b5e9fbd447a1@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/b5e9fbd447a126041157ffd9baa9afbe349cb225
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/ji/jitsi-videobridge/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ji/jitsi-videobridge/update.sh b/pkgs/by-name/ji/jitsi-videobridge/update.sh
index 8646e6573128..354b9b7ecdfc 100755
--- a/pkgs/by-name/ji/jitsi-videobridge/update.sh
+++ b/pkgs/by-name/ji/jitsi-videobridge/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl pup common-updater-scripts
+# shellcheck shell=bash
 
 set -eu -o pipefail
 
