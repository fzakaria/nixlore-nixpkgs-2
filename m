From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] cc-wrapper: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:35 +0000
Message-ID: <146601.patch.892494fde8d0@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/892494fde8d0aa80500a4443932d67684566d2d3
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh   | 1 +
 pkgs/build-support/cc-wrapper/gnat-wrapper.sh | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 2d36278b59fa..f3ecdcd5da41 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -1,4 +1,5 @@
 #! @shell@
+# shellcheck shell=bash
 set -eu -o pipefail +o posix
 shopt -s nullglob
 
diff --git a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
index 64add8055479..48498073e175 100644
--- a/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/gnat-wrapper.sh
@@ -1,4 +1,5 @@
 #! @shell@
+# shellcheck shell=bash
 set -eu -o pipefail +o posix
 shopt -s nullglob
 
