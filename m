From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] nixos/lib: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:38 +0000
Message-ID: <146601.patch.7024a41b470f@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/7024a41b470fd4b57ee1ea8ff5ca513b07f0dfce
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 nixos/lib/make-iso9660-image.sh  | 2 ++
 nixos/lib/make-system-tarball.sh | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/nixos/lib/make-iso9660-image.sh b/nixos/lib/make-iso9660-image.sh
index 5881195e461f..8794328b9576 100644
--- a/nixos/lib/make-iso9660-image.sh
+++ b/nixos/lib/make-iso9660-image.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 # Remove the initial slash from a path, since genisofs likes it that way.
 stripSlash() {
     res="$1"
diff --git a/nixos/lib/make-system-tarball.sh b/nixos/lib/make-system-tarball.sh
index b76a38bb8c9b..13df93404b53 100644
--- a/nixos/lib/make-system-tarball.sh
+++ b/nixos/lib/make-system-tarball.sh
@@ -1,3 +1,5 @@
+# shellcheck shell=bash
+
 # Remove the initial slash from a path, since genisofs likes it that way.
 stripSlash() {
     res="$1"
