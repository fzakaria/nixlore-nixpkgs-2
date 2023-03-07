From: "realweezerfan93" <aidendscheller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fix trailing whitespace
Date: Tue, 07 Mar 2023 00:22:34 +0000
Message-ID: <219905.patch.9ba9d009ac39@nixpkgs.nixlore.dev>
In-Reply-To: <219905@nixpkgs.nixlore.dev>
References: <219905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219905/commits/9ba9d009ac391b9ac2a855f66722df634dca7942
X-GitHub-Login: rwf93
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/masscan/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/masscan/default.nix b/pkgs/tools/security/masscan/default.nix
index 1d7597bc8166..107ffe92b2cc 100644
--- a/pkgs/tools/security/masscan/default.nix
+++ b/pkgs/tools/security/masscan/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    # Patches the missing "--resume" functionality 
+    # Patches the missing "--resume" functionality
     (fetchpatch {
       name = "resume.patch";
       url = "https://github.com/robertdavidgraham/masscan/commit/90791550bbdfac8905917a109ed74024161f14b3.patch";
