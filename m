From: "realweezerfan93" <aidendscheller@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fix trailing whitespace
Date: Tue, 07 Mar 2023 20:35:13 +0000
Message-ID: <220039.patch.08eb62728a94@nixpkgs.nixlore.dev>
In-Reply-To: <220039@nixpkgs.nixlore.dev>
References: <220039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220039/commits/08eb62728a9400b5db2360fe0fb2b51712ac2168
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9ba9d009ac391b9ac2a855f66722df634dca7942)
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
