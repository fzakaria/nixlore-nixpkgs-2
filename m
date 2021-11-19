From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] nuke-references: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:36 +0000
Message-ID: <146601.patch.98a51427f27b@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/98a51427f27bd14067747362ac9cace2afd2fca7
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/build-support/nuke-references/nuke-refs | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/nuke-references/nuke-refs b/pkgs/build-support/nuke-references/nuke-refs
index 8a5a65973fca..aa4003e954b0 100644
--- a/pkgs/build-support/nuke-references/nuke-refs
+++ b/pkgs/build-support/nuke-references/nuke-refs
@@ -1,4 +1,5 @@
 #! @shell@
+# shellcheck shell=bash
 
 fixupHooks=()
 
