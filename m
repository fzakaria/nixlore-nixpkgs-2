From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] jitsi-meet-prosody: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:19 +0000
Message-ID: <146601.patch.808705c56b9c@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/808705c56b9c910a5a48adf9506ad9341da69ee1
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/ji/jitsi-meet-prosody/update.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ji/jitsi-meet-prosody/update.sh b/pkgs/by-name/ji/jitsi-meet-prosody/update.sh
index 3c3695b1f6ad..06336eb333ea 100755
--- a/pkgs/by-name/ji/jitsi-meet-prosody/update.sh
+++ b/pkgs/by-name/ji/jitsi-meet-prosody/update.sh
@@ -1,5 +1,6 @@
 #!/usr/bin/env nix-shell
 #!nix-shell -i bash -p curl pup common-updater-scripts
+# shellcheck shell=bash
 
 set -eu -o pipefail
 
