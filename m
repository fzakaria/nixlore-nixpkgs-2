From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] pkg-config-wrapper: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:45:37 +0000
Message-ID: <146601.patch.4a556e733077@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/4a556e733077bffea385e05622721a60ad4e7fbe
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC1008.
---
 pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh b/pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh
index 1d43c8e162ab..e88b684b758a 100644
--- a/pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh
+++ b/pkgs/build-support/pkg-config-wrapper/pkg-config-wrapper.sh
@@ -1,4 +1,5 @@
 #! @shell@
+# shellcheck shell=bash
 set -eu -o pipefail +o posix
 shopt -s nullglob
 
