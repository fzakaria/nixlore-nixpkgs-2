From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/top-level/python-packages.nix
Date: Tue, 11 May 2021 09:43:24 +0000
Message-ID: <122559.patch.edca5eb7ff6e@nixpkgs.nixlore.dev>
In-Reply-To: <122559@nixpkgs.nixlore.dev>
References: <122559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122559/commits/edca5eb7ff6e4d5aba4500311c082f1bbcffa229
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2fdc7b8c5049..a7b3b9f62b0d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8647,7 +8647,7 @@ in {
 
   websockify = callPackage ../development/python-modules/websockify { };
 
-  webssh = disabledIf (!isPy3k) (callPackage ../development/python-modules/webssh { });
+  webssh = callPackage ../development/python-modules/webssh { };
 
   webtest = callPackage ../development/python-modules/webtest { };
 
