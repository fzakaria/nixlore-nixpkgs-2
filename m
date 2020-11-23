From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Clarified the meaning of FILE
Date: Mon, 23 Nov 2020 16:41:58 +0000
Message-ID: <104684.patch.2c569589d24f@nixpkgs.nixlore.dev>
In-Reply-To: <104684@nixpkgs.nixlore.dev>
References: <104684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104684/commits/2c569589d24f461db6f418b2bc7bc77736457c7b
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/fetch-kde-qt.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/maintainers/scripts/fetch-kde-qt.sh b/maintainers/scripts/fetch-kde-qt.sh
index 19f925e7cf9c..5d16a7fd9839 100755
--- a/maintainers/scripts/fetch-kde-qt.sh
+++ b/maintainers/scripts/fetch-kde-qt.sh
@@ -5,9 +5,9 @@ set -efuo pipefail
 
 print_usage() {
     echo "Usage: $0 [PATH|FILE]"
-    echo "This file expects a file 'fetch.sh' containing"
+    echo "This file expects a 'fetch.sh' containing"
     echo "   WGET_ARGS=(<base url>)"
-    echo "in PATH or as a sibling of FILE. If fetches all *.tar.xz.(sig|mirrorlist|sha256) files"
+    echo "in PATH or passed as FILE. If fetches all *.tar.xz.(sig|mirrorlist|sha256) files"
     echo "from <base url> and constructs a 'srcs.nix' file from them."
     echo ""
     echo "Sample invocation: $0 pkgs/development/libraries/kde-frameworks/"
