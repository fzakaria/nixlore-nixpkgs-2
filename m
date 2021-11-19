From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] desktop-file-utils: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:23 +0000
Message-ID: <146601.patch.8da75817066d@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/8da75817066dcc8b9b76046a9ad76afc9160eeb8
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 pkgs/by-name/de/desktop-file-utils/setup-hook.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/desktop-file-utils/setup-hook.sh b/pkgs/by-name/de/desktop-file-utils/setup-hook.sh
index af6b3fab34ee..ffc3e67d1023 100644
--- a/pkgs/by-name/de/desktop-file-utils/setup-hook.sh
+++ b/pkgs/by-name/de/desktop-file-utils/setup-hook.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 # Remove mimeinfo cache
 mimeinfoPreFixupPhase() {
     rm -f $out/share/applications/mimeinfo.cache
