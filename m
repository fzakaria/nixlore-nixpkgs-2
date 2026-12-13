From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] free5gc-n3iwf: pass go test -skip as a single flag
Date: Sun, 13 Dec 2026 04:53:57 +0000
Message-ID: <601680.patch.56594ae3dd3d@nixpkgs.nixlore.dev>
In-Reply-To: <601680@nixpkgs.nixlore.dev>
References: <601680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601680/commits/56594ae3dd3ddaacf9493f122023567b8cddfc37
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free5gc-n3iwf/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fr/free5gc-n3iwf/package.nix b/pkgs/by-name/fr/free5gc-n3iwf/package.nix
index 594d19855783..01d756da6cc0 100644
--- a/pkgs/by-name/fr/free5gc-n3iwf/package.nix
+++ b/pkgs/by-name/fr/free5gc-n3iwf/package.nix
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
   versionCheckProgramArg = "irrelevant"; # has no version flag, empty string didn't work
 
   checkFlags = [
-    "-skip TestCheckIKEMessage"
+    "-skip=TestCheckIKEMessage"
     # --- FAIL: TestCheckIKEMessage (0.00s)
     #     Error Trace:    /build/source/internal/ike/server_test.go:170
     #     Error:          Received unexpected error: dial udp 10.100.100.2:500: connect: network is unreachable
