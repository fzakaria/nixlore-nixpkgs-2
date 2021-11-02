From: "milahu" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix typo
Date: Tue, 02 Nov 2021 18:10:10 +0000
Message-ID: <144270.patch.cade6844bafb@nixpkgs.nixlore.dev>
In-Reply-To: <144270@nixpkgs.nixlore.dev>
References: <144270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144270/commits/cade6844bafb5dd718c5d13a6cb6a6920ee64397
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/auto-patchelf.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
index f4f7880ff815..3c1984ff105b 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.sh
@@ -176,7 +176,7 @@ findDependency() {
 
     if [ $depCacheInitialised -eq 0 ]; then
         for lib in "${autoPatchelfLibs[@]}"; do
-            find "$lib" -not -type -d '(' -name '*.so' -or -name '*.so.*' ')' | while read so; do addToDepCache "$so"; done
+            find "$lib" -not -type d '(' -name '*.so' -or -name '*.so.*' ')' | while read so; do addToDepCache "$so"; done
         done
         depCacheInitialised=1
     fi
