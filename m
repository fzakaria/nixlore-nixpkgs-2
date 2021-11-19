From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] remove-references-to: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:38 +0000
Message-ID: <146601.patch.494ab79781b3@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/494ab79781b3467d41faf92a316faedb5d45607d
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/build-support/remove-references-to/remove-references-to | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/remove-references-to/remove-references-to b/pkgs/build-support/remove-references-to/remove-references-to
index e24524d0c574..553071b02f99 100755
--- a/pkgs/build-support/remove-references-to/remove-references-to
+++ b/pkgs/build-support/remove-references-to/remove-references-to
@@ -1,4 +1,5 @@
 #! @shell@ -e
+# shellcheck shell=bash
 
 fixupHooks=()
 
