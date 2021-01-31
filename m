From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] test-driver: Add a comment linking back to this PR
Date: Sun, 31 Jan 2021 18:23:22 +0000
Message-ID: <111486.patch.7b33e9f68a46@nixpkgs.nixlore.dev>
In-Reply-To: <111486@nixpkgs.nixlore.dev>
References: <111486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111486/commits/7b33e9f68a469f01d9f5496f11d8ae25ae131660
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requested in review.

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 nixos/lib/test-driver/test-driver.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index 2b21944830e6..b2b3b978daa6 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -900,6 +900,7 @@ def run_tests() -> None:
                 traceback.print_exc()
                 sys.exit(1)
     else:
+        # Don't use locals(); see https://github.com/NixOS/nixpkgs/pull/111486.
         ptpython.repl.embed(globals())
 
     # TODO: Collect coverage data
