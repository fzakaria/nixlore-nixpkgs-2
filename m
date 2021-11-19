From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] blobby: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:55 +0000
Message-ID: <146601.patch.5a51a937d1b2@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/5a51a937d1b28fb0e0f831c4b4668fd9172995ff
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/by-name/bl/blobby/blobby.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bl/blobby/blobby.sh b/pkgs/by-name/bl/blobby/blobby.sh
index 3171c5a80b1b..64def4ad54b7 100644
--- a/pkgs/by-name/bl/blobby/blobby.sh
+++ b/pkgs/by-name/bl/blobby/blobby.sh
@@ -1,4 +1,5 @@
 #! @shell@
+# shellcheck shell=bash
 
 test -d ~/.blobby || {
   mkdir ~/.blobby
