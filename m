From: "Alex Holder" <s2031787@ed.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scli: remove @alexeyre from maintainers
Date: Tue, 22 Aug 2023 12:14:04 +0000
Message-ID: <250754.patch.1ac6a54fef2d@nixpkgs.nixlore.dev>
In-Reply-To: <250754@nixpkgs.nixlore.dev>
References: <250754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250754/commits/1ac6a54fef2d462b383c9e7ffe316600edee3bb8
X-GitHub-Login: ahldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/scli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/scli/default.nix b/pkgs/applications/misc/scli/default.nix
index 4da57993fb87a..7791f694e8579 100644
--- a/pkgs/applications/misc/scli/default.nix
+++ b/pkgs/applications/misc/scli/default.nix
@@ -53,6 +53,6 @@ python3.pkgs.buildPythonApplication rec {
     description = "Simple terminal user interface for Signal";
     homepage = "https://github.com/isamert/scli";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ alexeyre ];
+    maintainers = with maintainers; [ ];
   };
 }
