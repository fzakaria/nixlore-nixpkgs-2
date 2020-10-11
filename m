From: "Gabor Greif" <gabor@dfinity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/misc/vscode-extensions/update_installed_exts.sh
Date: Sun, 11 Oct 2020 23:26:33 +0000
Message-ID: <100282.patch.a3f09f0056b5@nixpkgs.nixlore.dev>
In-Reply-To: <100282@nixpkgs.nixlore.dev>
References: <100282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100282/commits/a3f09f0056b54494798097c2315f606aaa4c9096
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vscode-extensions/update_installed_exts.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vscode-extensions/update_installed_exts.sh b/pkgs/misc/vscode-extensions/update_installed_exts.sh
index f5ac9abda9c3..659ed8da791e 100755
--- a/pkgs/misc/vscode-extensions/update_installed_exts.sh
+++ b/pkgs/misc/vscode-extensions/update_installed_exts.sh
@@ -44,7 +44,7 @@ function get_vsixpkg() {
 EOF
 }
 
-# See if we can find our code binary somewhere.
+# See if we can find our `code` binary somewhere.
 if [ $# -ne 0 ]; then
     CODE=$1
 else
