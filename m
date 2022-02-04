From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: test
Date: Fri, 04 Feb 2022 22:00:26 +0000
Message-ID: <158168.patch.a8a32a870748@nixpkgs.nixlore.dev>
In-Reply-To: <158168@nixpkgs.nixlore.dev>
References: <158168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158168/commits/a8a32a8707481d068b6661406c938c94c6840a2f
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eb3ae6a8e051..2f6b24177fb4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20924,7 +20924,7 @@ with pkgs;
     go = buildPackages.go_1_16;
   };
   buildGo117Module = callPackage ../development/go-modules/generic {
-    go = buildPackages.go_1_17;
+    go = buildPackages.go_1_18;
   };
   buildGo118Module = callPackage ../development/go-modules/generic {
     go = buildPackages.go_1_18;
