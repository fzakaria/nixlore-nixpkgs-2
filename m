From: "Yegor Timoshenko" <yegortimoshenko@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] tests/eval-test: Add --show-trace from #44
Date: Sat, 20 Jun 2020 11:10:51 +0000
Message-ID: <91160.patch.f1952eae0421@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/f1952eae0421a3c1fe19f93679443af3246afc08
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 tests/eval-test.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tests/eval-test.sh b/tests/eval-test.sh
index 0e7fca1cc7b1..f07dc15806b7 100755
--- a/tests/eval-test.sh
+++ b/tests/eval-test.sh
@@ -11,5 +11,6 @@ for profile in $(find . -name default.nix); do
     -I nixos-config=tests/eval-test.nix \
     -I nixos-hardware-profile=$profile \
     -A system \
-    --dry-run
+    --dry-run \
+    --show-trace
 done
