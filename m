From: "Alex Holder" <s2031787@ed.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nimbo: remove @alexeyre from maintainers
Date: Tue, 22 Aug 2023 12:14:03 +0000
Message-ID: <250754.patch.c21e5471a88e@nixpkgs.nixlore.dev>
In-Reply-To: <250754@nixpkgs.nixlore.dev>
References: <250754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250754/commits/c21e5471a88e2ca2996dd6a295cbfcc81c8b1611
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/nimbo/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/nimbo/default.nix b/pkgs/applications/misc/nimbo/default.nix
index 5ad86eeccd448..ffc01c747f9b4 100644
--- a/pkgs/applications/misc/nimbo/default.nix
+++ b/pkgs/applications/misc/nimbo/default.nix
@@ -52,6 +52,6 @@ python3.pkgs.buildPythonApplication rec {
     description = "Run machine learning jobs on AWS with a single command";
     homepage = "https://github.com/nimbo-sh/nimbo";
     license = licenses.bsl11;
-    maintainers = with maintainers; [ alexeyre noreferences ];
+    maintainers = with maintainers; [ noreferences ];
   };
 }
