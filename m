From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] fixup! remove extra space
Date: Wed, 17 Aug 2022 22:05:46 +0000
Message-ID: <187178.patch.0e5f2dacc36a@nixpkgs.nixlore.dev>
In-Reply-To: <187178@nixpkgs.nixlore.dev>
References: <187178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187178/commits/0e5f2dacc36a34572bebb61b3a01abdfe474437f
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6fc839254760..40cd8e857c16 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3987,7 +3987,7 @@ with pkgs;
   hebcal = callPackage ../tools/misc/hebcal {};
 
   hebbot = callPackage ../servers/matrix-hebbot {
-     inherit (darwin.apple_sdk.frameworks) Security;
+    inherit (darwin.apple_sdk.frameworks) Security;
   };
 
   hexio = callPackage ../development/tools/hexio { };
