From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] maintainers/scripts: Indicate shell to ShellCheck
Date: Fri, 19 Nov 2021 09:46:37 +0000
Message-ID: <146601.patch.dce8d9f3329a@nixpkgs.nixlore.dev>
In-Reply-To: <146601@nixpkgs.nixlore.dev>
References: <146601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146601/commits/dce8d9f3329a92d7f745a049ff8406d16dcc4943
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ShellCheck SC2148.
---
 maintainers/scripts/patchelf-hints.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/patchelf-hints.sh b/maintainers/scripts/patchelf-hints.sh
index 802ecab0f0a1..9daa737972cf 100755
--- a/maintainers/scripts/patchelf-hints.sh
+++ b/maintainers/scripts/patchelf-hints.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 
 usage() {
     echo "
