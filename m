From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] bintools-wrapper: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:34 +0000
Message-ID: <146601.patch.66969ad13d00@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/66969ad13d00526c377916d7fa91ea52b06007ea
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/build-support/bintools-wrapper/ld-solaris-wrapper.sh | 1 +
 pkgs/build-support/bintools-wrapper/ld-wrapper.sh         | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/build-support/bintools-wrapper/ld-solaris-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-solaris-wrapper.sh
index 5d81e34a047f..a31120f72073 100644
--- a/pkgs/build-support/bintools-wrapper/ld-solaris-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-solaris-wrapper.sh
@@ -1,4 +1,5 @@
 #!@shell@
+# shellcheck shell=bash
 set -eu -o pipefail
 shopt -s nullglob
 
diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index dd751666a1c9..873f5104f1c1 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -1,4 +1,5 @@
 #! @shell@
+# shellcheck shell=bash
 set -eu -o pipefail +o posix
 shopt -s nullglob
 
